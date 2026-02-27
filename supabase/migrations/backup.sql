


SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;


COMMENT ON SCHEMA "public" IS 'standard public schema';



CREATE EXTENSION IF NOT EXISTS "pg_graphql" WITH SCHEMA "graphql";






CREATE EXTENSION IF NOT EXISTS "pg_stat_statements" WITH SCHEMA "extensions";






CREATE EXTENSION IF NOT EXISTS "pgcrypto" WITH SCHEMA "extensions";






CREATE EXTENSION IF NOT EXISTS "supabase_vault" WITH SCHEMA "vault";






CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA "extensions";






CREATE TYPE "public"."delivery_status_enum" AS ENUM (
    'pending',
    'processing',
    'out_for_delivery',
    'delivered',
    'cancelled'
);


ALTER TYPE "public"."delivery_status_enum" OWNER TO "postgres";


CREATE TYPE "public"."order_status" AS ENUM (
    'processing',
    'shipped',
    'delivered'
);


ALTER TYPE "public"."order_status" OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."admin_add_stock"("p_id" "uuid", "p_quantity" integer) RETURNS "void"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public', 'pg_catalog'
    AS $$
BEGIN
  -- authorization
  IF auth.role() <> 'admin' THEN
    RAISE EXCEPTION 'Not authorized' USING ERRCODE = '42501';
  END IF;

  -- input validation
  IF p_quantity IS NULL OR p_quantity <= 0 THEN
    RAISE EXCEPTION 'Quantity must be a positive integer' USING ERRCODE = '22023';
  END IF;

  -- perform update and detect missing product
  UPDATE public.products
  SET stock = stock + p_quantity,
      updated_at = pg_catalog.now()
  WHERE id = p_id
  RETURNING id INTO STRICT p_id;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Product % not found', p_id USING ERRCODE = 'P0002';
  END IF;
END;
$$;


ALTER FUNCTION "public"."admin_add_stock"("p_id" "uuid", "p_quantity" integer) OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."admin_assign_delivery"("p_order_id" "uuid", "p_delivery_user_id" "uuid") RETURNS "void"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public', 'pg_catalog'
    AS $$
begin
    if auth.role() <> 'admin' then
        raise exception 'Not authorized';
    end if;

    update orders
    set delivery_user_id = p_delivery_user_id,
        updated_at = now()
    where id = p_order_id;
end;
$$;


ALTER FUNCTION "public"."admin_assign_delivery"("p_order_id" "uuid", "p_delivery_user_id" "uuid") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."admin_delete_product"("p_id" "uuid") RETURNS "void"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public', 'pg_catalog'
    AS $$
begin
    if auth.role() <> 'admin' then
        raise exception 'Not authorized';
    end if;

    delete from public.products where id = p_id;
end;
$$;


ALTER FUNCTION "public"."admin_delete_product"("p_id" "uuid") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."admin_get_dashboard_stats"() RETURNS json
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public', 'pg_catalog'
    AS $$
declare
  _is_admin bool;
  _total_orders int;
  _total_revenue numeric;
  _pending_orders int;
  _delivered_orders int;
  _top_products json;
begin
  select (auth.jwt() ->> 'admin')::bool into _is_admin;
  if not _is_admin then
    raise exception 'Not authorized';
  end if;

  select count(*) into _total_orders from public.orders;
  select coalesce(sum(total_amount),0) into _total_revenue from public.orders where status = 'delivered';
  select count(*) into _pending_orders from public.orders where status = 'processing';
  select count(*) into _delivered_orders from public.orders where status = 'delivered';

  select json_agg(row_to_json(t)) into _top_products
  from (
      select p.id as product_id, p.name, p.image, count(*) as total_sold
      from public.order_items oi
      join public.products p on p.id = oi.product_id
      group by p.id, p.name, p.image
      order by total_sold desc
      limit 5
  ) t;

  return json_build_object(
    'total_orders', _total_orders,
    'total_revenue', _total_revenue,
    'pending_orders', _pending_orders,
    'delivered_orders', _delivered_orders,
    'top_products', _top_products
  );
end;
$$;


ALTER FUNCTION "public"."admin_get_dashboard_stats"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."admin_get_low_stock"() RETURNS TABLE("id" "uuid", "name" "text", "stock" integer)
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public', 'pg_catalog'
    AS $$
begin
  return query
  select p.id, p.name, p.stock
  from public.products p
  where p.stock < 5
  order by p.stock asc;
end;
$$;


ALTER FUNCTION "public"."admin_get_low_stock"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."admin_update_order_status"("p_order_id" "uuid", "p_status" "text") RETURNS "void"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public', 'pg_catalog'
    AS $$
begin
    if auth.role() <> 'admin' then
        raise exception 'Not authorized';
    end if;

    update public.orders
    set status = p_status,
        updated_at = now()
    where id = p_order_id;
end;
$$;


ALTER FUNCTION "public"."admin_update_order_status"("p_order_id" "uuid", "p_status" "text") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."admin_update_order_status"("p_order_id" "uuid", "p_status" "public"."order_status") RETURNS "void"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public', 'pg_catalog'
    AS $$
begin
    if auth.role() <> 'admin' then
        raise exception 'Not authorized';
    end if;

    update public.orders
    set status = p_status,
        updated_at = now()
    where id = p_order_id;
end;
$$;


ALTER FUNCTION "public"."admin_update_order_status"("p_order_id" "uuid", "p_status" "public"."order_status") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."admin_update_review_status"("p_review_id" "uuid", "p_status" "text") RETURNS "void"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public', 'pg_catalog'
    AS $$
begin
  if auth.role() <> 'admin' then
    raise exception 'Not authorized';
  end if;

  if p_status not in ('approved','rejected','pending') then
    raise exception 'Invalid status';
  end if;

  update public.reviews
  set status = p_status
  where id = p_review_id;
end;
$$;


ALTER FUNCTION "public"."admin_update_review_status"("p_review_id" "uuid", "p_status" "text") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."admin_upsert_product"("p_id" "uuid", "p_name" "text", "p_description" "text", "p_type" "text", "p_category" "text", "p_price" numeric, "p_stock" integer, "p_featured" boolean, "p_main_image" "text") RETURNS "uuid"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public', 'pg_catalog'
    AS $$
declare
    new_id uuid := p_id;
begin
    if auth.role() <> 'admin' then
        raise exception 'Not authorized';
    end if;

    if p_id is null then
        -- Insert new product
        insert into public.products(name, description, type, category, price, stock, featured, main_image)
        values (p_name, p_description, p_type, p_category, p_price, p_stock, p_featured, p_main_image)
        returning id into new_id;
    else
        -- Update existing product
        update public.products
        set name = p_name,
            description = p_description,
            type = p_type,
            category = p_category,
            price = p_price,
            stock = p_stock,
            featured = p_featured,
            main_image = p_main_image,
            updated_at = now()
        where id = p_id;
    end if;

    return new_id;
end;
$$;


ALTER FUNCTION "public"."admin_upsert_product"("p_id" "uuid", "p_name" "text", "p_description" "text", "p_type" "text", "p_category" "text", "p_price" numeric, "p_stock" integer, "p_featured" boolean, "p_main_image" "text") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."checkout_cart"("p_user_id" "uuid") RETURNS "uuid"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
declare
  new_order_id uuid;
  caller_uid uuid;
begin
  -- 0. Fetch caller's auth.uid()
  select auth.uid() into caller_uid;

  -- 1. Security check: prevent checkout for another user
  if caller_uid is null or caller_uid <> p_user_id then
    raise exception 'Unauthorized: you can only checkout your own cart.';
  end if;

  -- 2. Create new order
  insert into orders (user_id, total_price)
  values (
    p_user_id,
    (select coalesce(sum(price * quantity), 0)
     from cart_items
     where user_id = p_user_id)
  )
  returning id into new_order_id;

  -- 3. Copy cart items to order_items
  insert into order_items (order_id, product_id, product_name, quantity, price, created_at)
  select
    new_order_id,
    c.product_id,
    p.name,
    c.quantity,
    p.price,
    now()
  from cart_items c
  join products p on p.id = c.product_id
  where c.user_id = p_user_id;

  -- 4. Clear cart
  delete from cart_items where user_id = p_user_id;

  -- 5. Return new order ID
  return new_order_id;
end;
$$;


ALTER FUNCTION "public"."checkout_cart"("p_user_id" "uuid") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."checkout_cart"("p_user_id" "uuid", "p_address_id" "uuid", "p_requested_delivery_at" timestamp with time zone DEFAULT NULL::timestamp with time zone) RETURNS "uuid"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
declare
  new_order_id uuid;
  caller_uid uuid;
  insufficient_product text;
  addr_user uuid;
  -- address snapshot vars
  a_name text;
  a_phone text;
  a_province text;
  a_district text;
  a_city text;
  a_line text;
begin
  -- 0. who is calling?
  select auth.uid() into caller_uid;

  if caller_uid is null or caller_uid <> p_user_id then
    raise exception 'Unauthorized: you can only checkout your own cart.';
  end if;

  -- 1. validate address belongs to user and fetch snapshot
  select user_id, name, phone, province, district, city, address_line
  into addr_user, a_name, a_phone, a_province, a_district, a_city, a_line
  from shipping_addresses
  where id = p_address_id;

  if addr_user is null then
    raise exception 'Invalid address: address not found.';
  end if;

  if addr_user <> p_user_id then
    raise exception 'Unauthorized: address does not belong to the user.';
  end if;

  -- 2. check stock for all cart items
  select p.name
  into insufficient_product
  from cart_items c
  join products p on p.id = c.product_id
  where c.user_id = p_user_id
  and c.quantity > p.stock
  limit 1;

  if insufficient_product is not null then
    raise exception 'Insufficient stock for product: %', insufficient_product;
  end if;

  -- 3. create order with frozen address snapshot and requested_delivery_at
  insert into orders(
    user_id,
    total_price,
    created_at,
    shipping_address_id,
    shipping_name,
    shipping_phone,
    shipping_province,
    shipping_district,
    shipping_city,
    shipping_line,
    requested_delivery_at
  )
  values (
    p_user_id,
    (select coalesce(sum(p.price * c.quantity), 0)
     from cart_items c
     join products p on p.id = c.product_id
     where c.user_id = p_user_id),
    now(),
    p_address_id,
    a_name,
    a_phone,
    a_province,
    a_district,
    a_city,
    a_line,
    p_requested_delivery_at
  )
  returning id into new_order_id;

  -- 4. copy cart items to order_items (price captured from products at checkout)
  insert into order_items(order_id, product_id, product_name, quantity, price, created_at)
  select
    new_order_id,
    c.product_id,
    p.name,
    c.quantity,
    p.price,
    now()
  from cart_items c
  join products p on p.id = c.product_id
  where c.user_id = p_user_id;

  -- 5. deduct stock
  update products p
  set stock = stock - c.quantity
  from cart_items c
  where c.user_id = p_user_id
    and p.id = c.product_id;

  -- 6. clear cart
  delete from cart_items where user_id = p_user_id;

  return new_order_id;
exception
  when others then
    -- bubble up clear error message
    raise;
end;
$$;


ALTER FUNCTION "public"."checkout_cart"("p_user_id" "uuid", "p_address_id" "uuid", "p_requested_delivery_at" timestamp with time zone) OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."create_payment_intent"("p_order_id" "uuid") RETURNS "uuid"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public', 'pg_catalog'
    AS $$
declare
  intent_id uuid;
begin
  insert into public.payment_intents (user_id, order_id, amount)
  select user_id, id, total_price from public.orders where id = p_order_id
  returning id into intent_id;

  return intent_id;
end;
$$;


ALTER FUNCTION "public"."create_payment_intent"("p_order_id" "uuid") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."handle_new_user"() RETURNS "trigger"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'pgcatalog', 'public'
    AS $$
begin
  insert into profiles (id, full_name, phone, address)
  values (new.id, new.raw_user_meta_data->>'name', new.raw_user_meta_data->>'phone', new.raw_user_meta_data->>'address');
  return new;
end;
$$;


ALTER FUNCTION "public"."handle_new_user"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."is_admin"() RETURNS boolean
    LANGUAGE "sql" SECURITY DEFINER
    SET "search_path" TO 'public', 'pg_catalog'
    AS $$
  select coalesce(
    auth.jwt()->'user_metadata'->>'role' = 'admin',
    false
  );
$$;


ALTER FUNCTION "public"."is_admin"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."mock_payment_fail"("p_intent_id" "uuid") RETURNS "void"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public', 'pg_catalog'
    AS $$
declare
  v_order_id uuid;
begin
  update public.payment_intents
  set status = 'failed'
  where id = p_intent_id;

  select order_id into v_order_id from public.payment_intents where id = p_intent_id;

  update public.orders
  set payment_status = 'failed'
  where id = v_order_id;

  update public.orders
  set status = 'cancelled'
  where id = v_order_id;
end;
$$;


ALTER FUNCTION "public"."mock_payment_fail"("p_intent_id" "uuid") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."mock_payment_success"("p_intent_id" "uuid") RETURNS "void"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public', 'pg_catalog'
    AS $$
DECLARE
  v_order_id uuid;
BEGIN
  -- 1. Mark payment as successful
  UPDATE public.payment_intents
  SET status = 'success'
  WHERE id = p_intent_id;

  -- 2. Fetch order_id
  SELECT order_id INTO v_order_id FROM public.payment_intents WHERE id = p_intent_id;

  -- 3. Update order payment status
  UPDATE public.orders
  SET payment_status = 'paid'
  WHERE id = v_order_id;

  -- 4. (Optional) change order status to "processing"
  UPDATE public.orders
  SET status = 'processing'
  WHERE id = v_order_id;
END;
$$;


ALTER FUNCTION "public"."mock_payment_success"("p_intent_id" "uuid") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."rider_update_delivery_status"("p_job_id" "uuid", "p_status" "text") RETURNS "void"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public', 'pg_catalog'
    AS $$
begin
  update public.delivery_jobs
  set status = p_status
  where id = p_job_id 
    and assigned_to = auth.uid();
end;
$$;


ALTER FUNCTION "public"."rider_update_delivery_status"("p_job_id" "uuid", "p_status" "text") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."set_delivered_timestamp"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public', 'pg_catalog'
    AS $$
begin
  if NEW.status = 'delivered' and OLD.status <> 'delivered' then
    NEW.delivered_at = now();
  end if;
  return NEW;
end;
$$;


ALTER FUNCTION "public"."set_delivered_timestamp"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."set_timestamp"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public', 'pg_catalog'
    AS $$
BEGIN
  NEW.updated_at := now();
  RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."set_timestamp"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."set_updated_at"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'pg_catalog', 'public'
    AS $$
BEGIN
  NEW.updated_at := now();
  RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."set_updated_at"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."sync_order_delivery_status"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public', 'pg_catalog'
    AS $$
BEGIN
  IF NEW.status = 'delivered' THEN
    UPDATE public.orders
    SET status = 'delivered'
    WHERE id = NEW.order_id;
  END IF;

  RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."sync_order_delivery_status"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."update_updated_at"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'pg_catalog', 'public'
    AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."update_updated_at"() OWNER TO "postgres";

SET default_tablespace = '';

SET default_table_access_method = "heap";


CREATE TABLE IF NOT EXISTS "public"."cart_items" (
    "id" bigint NOT NULL,
    "user_id" "uuid" NOT NULL,
    "product_id" "uuid" NOT NULL,
    "quantity" integer DEFAULT 1 NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"()
);


ALTER TABLE "public"."cart_items" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."cart_items_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."cart_items_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."cart_items_id_seq" OWNED BY "public"."cart_items"."id";



CREATE TABLE IF NOT EXISTS "public"."delivery_jobs" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "order_id" "uuid" NOT NULL,
    "assigned_to" "uuid",
    "status" "text" DEFAULT 'pending'::"text" NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"(),
    "updated_at" timestamp with time zone
);


ALTER TABLE "public"."delivery_jobs" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."order_items" (
    "id" bigint NOT NULL,
    "order_id" "uuid" NOT NULL,
    "product_id" "uuid" NOT NULL,
    "product_name" "text" NOT NULL,
    "quantity" integer DEFAULT 1 NOT NULL,
    "price" numeric(10,2) DEFAULT 0 NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"()
);


ALTER TABLE "public"."order_items" OWNER TO "postgres";


CREATE SEQUENCE IF NOT EXISTS "public"."order_items_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."order_items_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."order_items_id_seq" OWNED BY "public"."order_items"."id";



CREATE TABLE IF NOT EXISTS "public"."orders" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "user_id" "uuid" NOT NULL,
    "total_price" numeric(10,2) DEFAULT 0 NOT NULL,
    "status" "text" DEFAULT 'pending'::"text" NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "delivery_status" "public"."delivery_status_enum" DEFAULT 'pending'::"public"."delivery_status_enum",
    "shipping_address_id" "uuid",
    "shipping_name" "text",
    "shipping_phone" "text",
    "shipping_province" "text",
    "shipping_district" "text",
    "shipping_city" "text",
    "shipping_line" "text",
    "shipping_note" "text",
    "requested_delivery_at" timestamp with time zone,
    "delivered_at" timestamp with time zone
);


ALTER TABLE "public"."orders" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."payment_intents" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "user_id" "uuid" NOT NULL,
    "order_id" "uuid" NOT NULL,
    "amount" numeric NOT NULL,
    "status" "text" DEFAULT 'pending'::"text" NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"(),
    "updated_at" timestamp with time zone
);


ALTER TABLE "public"."payment_intents" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."product_images" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "product_id" "uuid" NOT NULL,
    "image_url" "text" NOT NULL,
    "position" integer DEFAULT 0 NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


ALTER TABLE "public"."product_images" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."products" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "name" "text" NOT NULL,
    "description" "text",
    "type" "text" NOT NULL,
    "category" "text",
    "price" numeric(10,2) DEFAULT 0 NOT NULL,
    "stock" integer DEFAULT 0 NOT NULL,
    "featured" boolean DEFAULT false NOT NULL,
    "main_image" "text",
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


ALTER TABLE "public"."products" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."profiles" (
    "id" "uuid" NOT NULL,
    "full_name" "text",
    "phone" "text",
    "address" "text",
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "avatar_url" "text"
);


ALTER TABLE "public"."profiles" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."review_images" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "review_id" "uuid" NOT NULL,
    "image_url" "text" NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


ALTER TABLE "public"."review_images" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."reviews" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "user_id" "uuid" NOT NULL,
    "product_id" "uuid" NOT NULL,
    "rating" integer NOT NULL,
    "review_text" "text",
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "status" "text" DEFAULT 'pending'::"text",
    CONSTRAINT "reviews_rating_check" CHECK ((("rating" >= 1) AND ("rating" <= 5)))
);


ALTER TABLE "public"."reviews" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."shipping_addresses" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "user_id" "uuid" NOT NULL,
    "name" "text" NOT NULL,
    "phone" "text" NOT NULL,
    "province" "text",
    "district" "text",
    "city" "text",
    "address_line" "text" NOT NULL,
    "is_default" boolean DEFAULT false NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone
);


ALTER TABLE "public"."shipping_addresses" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."wishlist" (
    "id" bigint NOT NULL,
    "user_id" "uuid",
    "product_id" "uuid" NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"()
);


ALTER TABLE "public"."wishlist" OWNER TO "postgres";


ALTER TABLE "public"."wishlist" ALTER COLUMN "id" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME "public"."wishlist_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);



ALTER TABLE ONLY "public"."cart_items" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."cart_items_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."order_items" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."order_items_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."cart_items"
    ADD CONSTRAINT "cart_items_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."delivery_jobs"
    ADD CONSTRAINT "delivery_jobs_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."order_items"
    ADD CONSTRAINT "order_items_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."orders"
    ADD CONSTRAINT "orders_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."payment_intents"
    ADD CONSTRAINT "payment_intents_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."product_images"
    ADD CONSTRAINT "product_images_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."products"
    ADD CONSTRAINT "products_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."profiles"
    ADD CONSTRAINT "profiles_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."review_images"
    ADD CONSTRAINT "review_images_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."reviews"
    ADD CONSTRAINT "reviews_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."shipping_addresses"
    ADD CONSTRAINT "shipping_addresses_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."wishlist"
    ADD CONSTRAINT "wishlist_pkey" PRIMARY KEY ("id");



CREATE INDEX "idx_product_images_product" ON "public"."product_images" USING "btree" ("product_id");



CREATE INDEX "idx_products_category" ON "public"."products" USING "btree" ("category");



CREATE INDEX "idx_products_type" ON "public"."products" USING "btree" ("type");



CREATE UNIQUE INDEX "unique_user_product_in_cart" ON "public"."cart_items" USING "btree" ("user_id", "product_id");



CREATE UNIQUE INDEX "unique_user_product_review" ON "public"."reviews" USING "btree" ("user_id", "product_id");



CREATE OR REPLACE TRIGGER "delivery_jobs_set_timestamp" BEFORE UPDATE ON "public"."delivery_jobs" FOR EACH ROW EXECUTE FUNCTION "public"."set_timestamp"();



CREATE OR REPLACE TRIGGER "tr_sync_order_delivery" AFTER UPDATE ON "public"."delivery_jobs" FOR EACH ROW EXECUTE FUNCTION "public"."sync_order_delivery_status"();



CREATE OR REPLACE TRIGGER "trg_order_delivered_timestamp" BEFORE UPDATE ON "public"."orders" FOR EACH ROW EXECUTE FUNCTION "public"."set_delivered_timestamp"();



CREATE OR REPLACE TRIGGER "trg_payment_intents_updated_at" BEFORE UPDATE ON "public"."payment_intents" FOR EACH ROW EXECUTE FUNCTION "public"."set_updated_at"();



CREATE OR REPLACE TRIGGER "update_cart_items_updated_at" BEFORE UPDATE ON "public"."cart_items" FOR EACH ROW EXECUTE FUNCTION "public"."update_updated_at"();



CREATE OR REPLACE TRIGGER "update_order_items_updated_at" BEFORE UPDATE ON "public"."order_items" FOR EACH ROW EXECUTE FUNCTION "public"."update_updated_at"();



CREATE OR REPLACE TRIGGER "update_orders_updated_at" BEFORE UPDATE ON "public"."orders" FOR EACH ROW EXECUTE FUNCTION "public"."update_updated_at"();



CREATE OR REPLACE TRIGGER "update_products_updated_at" BEFORE UPDATE ON "public"."products" FOR EACH ROW EXECUTE FUNCTION "public"."update_updated_at"();



CREATE OR REPLACE TRIGGER "update_shipping_addresses_updated_at" BEFORE UPDATE ON "public"."shipping_addresses" FOR EACH ROW EXECUTE FUNCTION "public"."update_updated_at"();



ALTER TABLE ONLY "public"."cart_items"
    ADD CONSTRAINT "cart_items_product_id_fkey" FOREIGN KEY ("product_id") REFERENCES "public"."products"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."cart_items"
    ADD CONSTRAINT "cart_items_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "auth"."users"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."delivery_jobs"
    ADD CONSTRAINT "delivery_jobs_assigned_to_fkey" FOREIGN KEY ("assigned_to") REFERENCES "auth"."users"("id") ON DELETE SET NULL;



ALTER TABLE ONLY "public"."delivery_jobs"
    ADD CONSTRAINT "delivery_jobs_order_id_fkey" FOREIGN KEY ("order_id") REFERENCES "public"."orders"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."order_items"
    ADD CONSTRAINT "order_items_order_id_fkey" FOREIGN KEY ("order_id") REFERENCES "public"."orders"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."order_items"
    ADD CONSTRAINT "order_items_product_id_fkey" FOREIGN KEY ("product_id") REFERENCES "public"."products"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."orders"
    ADD CONSTRAINT "orders_shipping_address_id_fkey" FOREIGN KEY ("shipping_address_id") REFERENCES "public"."shipping_addresses"("id") ON DELETE SET NULL;



ALTER TABLE ONLY "public"."orders"
    ADD CONSTRAINT "orders_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "auth"."users"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."payment_intents"
    ADD CONSTRAINT "payment_intents_order_id_fkey" FOREIGN KEY ("order_id") REFERENCES "public"."orders"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."payment_intents"
    ADD CONSTRAINT "payment_intents_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "auth"."users"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."product_images"
    ADD CONSTRAINT "product_images_product_id_fkey" FOREIGN KEY ("product_id") REFERENCES "public"."products"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."profiles"
    ADD CONSTRAINT "profiles_id_fkey" FOREIGN KEY ("id") REFERENCES "auth"."users"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."review_images"
    ADD CONSTRAINT "review_images_review_id_fkey" FOREIGN KEY ("review_id") REFERENCES "public"."reviews"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."reviews"
    ADD CONSTRAINT "reviews_product_id_fkey" FOREIGN KEY ("product_id") REFERENCES "public"."products"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."reviews"
    ADD CONSTRAINT "reviews_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "auth"."users"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."shipping_addresses"
    ADD CONSTRAINT "shipping_addresses_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "auth"."users"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."wishlist"
    ADD CONSTRAINT "wishlist_product_fk" FOREIGN KEY ("product_id") REFERENCES "public"."products"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."wishlist"
    ADD CONSTRAINT "wishlist_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "auth"."users"("id") ON DELETE CASCADE;



CREATE POLICY "Admin can assign jobs" ON "public"."delivery_jobs" FOR INSERT TO "authenticated" WITH CHECK (("auth"."role"() = 'admin'::"text"));



CREATE POLICY "Admin can view all jobs" ON "public"."delivery_jobs" FOR SELECT TO "authenticated" USING (("auth"."role"() = 'admin'::"text"));



CREATE POLICY "Admin manage review images" ON "public"."review_images" TO "authenticated" USING (("auth"."role"() = 'admin'::"text")) WITH CHECK (("auth"."role"() = 'admin'::"text"));



CREATE POLICY "Admin manage reviews" ON "public"."reviews" TO "authenticated" USING (("auth"."role"() = 'admin'::"text")) WITH CHECK (("auth"."role"() = 'admin'::"text"));



CREATE POLICY "Admins can delete product images" ON "public"."product_images" FOR DELETE USING (("auth"."role"() = 'admin'::"text"));



CREATE POLICY "Admins can delete products" ON "public"."products" FOR DELETE USING (("auth"."role"() = 'admin'::"text"));



CREATE POLICY "Admins can do anything on order order_items" ON "public"."order_items" TO "authenticated" USING ("public"."is_admin"()) WITH CHECK ("public"."is_admin"());



CREATE POLICY "Admins can do anything on orders" ON "public"."orders" TO "authenticated" USING ("public"."is_admin"()) WITH CHECK ("public"."is_admin"());



CREATE POLICY "Admins can do anything on product_images" ON "public"."product_images" TO "authenticated" USING ("public"."is_admin"()) WITH CHECK ("public"."is_admin"());



CREATE POLICY "Admins can do anything on products" ON "public"."delivery_jobs" TO "authenticated" USING ("public"."is_admin"()) WITH CHECK ("public"."is_admin"());



CREATE POLICY "Admins can do anything on products" ON "public"."products" TO "authenticated" USING ("public"."is_admin"()) WITH CHECK ("public"."is_admin"());



CREATE POLICY "Admins can do anything on profiles" ON "public"."profiles" TO "authenticated" USING ("public"."is_admin"()) WITH CHECK ("public"."is_admin"());



CREATE POLICY "Admins can do anything on review_images" ON "public"."review_images" TO "authenticated" USING ("public"."is_admin"()) WITH CHECK ("public"."is_admin"());



CREATE POLICY "Admins can do anything on reviews" ON "public"."reviews" TO "authenticated" USING ("public"."is_admin"()) WITH CHECK ("public"."is_admin"());



CREATE POLICY "Admins can do anything on shipping_addresses" ON "public"."shipping_addresses" TO "authenticated" USING ("public"."is_admin"()) WITH CHECK ("public"."is_admin"());



CREATE POLICY "Admins can insert product images" ON "public"."product_images" FOR INSERT TO "authenticated" WITH CHECK (("auth"."role"() = 'admin'::"text"));



CREATE POLICY "Admins can insert products" ON "public"."products" FOR INSERT TO "authenticated" WITH CHECK (("auth"."role"() = 'admin'::"text"));



CREATE POLICY "Admins can update payments" ON "public"."payment_intents" FOR UPDATE TO "authenticated" USING ((("auth"."jwt"() ->> 'role'::"text") = 'admin'::"text"));



CREATE POLICY "Admins can update product images" ON "public"."product_images" FOR UPDATE USING (("auth"."role"() = 'admin'::"text"));



CREATE POLICY "Admins can update products" ON "public"."products" FOR UPDATE USING (("auth"."role"() = 'admin'::"text"));



CREATE POLICY "Admins can update stock" ON "public"."products" FOR UPDATE USING (("auth"."role"() = 'admin'::"text")) WITH CHECK (("auth"."role"() = 'admin'::"text"));



CREATE POLICY "Allow profile insert for signup" ON "public"."profiles" FOR INSERT WITH CHECK (true);



CREATE POLICY "Public can read product images" ON "public"."product_images" FOR SELECT USING (true);



CREATE POLICY "Public can read products" ON "public"."products" FOR SELECT USING (true);



CREATE POLICY "Public can read review images" ON "public"."review_images" FOR SELECT USING (true);



CREATE POLICY "Riders can update job status" ON "public"."delivery_jobs" FOR UPDATE TO "authenticated" USING (("assigned_to" = "auth"."uid"()));



CREATE POLICY "Riders can view own jobs" ON "public"."delivery_jobs" FOR SELECT TO "authenticated" USING (("assigned_to" = "auth"."uid"()));



CREATE POLICY "Users add review images" ON "public"."review_images" FOR INSERT TO "authenticated" WITH CHECK ((EXISTS ( SELECT 1
   FROM "public"."reviews" "r"
  WHERE (("r"."id" = "review_images"."review_id") AND ("r"."user_id" = "auth"."uid"())))));



CREATE POLICY "Users can add to cart" ON "public"."cart_items" FOR INSERT TO "authenticated" WITH CHECK (("auth"."uid"() = "user_id"));



CREATE POLICY "Users can add to wishlist" ON "public"."wishlist" FOR INSERT TO "authenticated" WITH CHECK (("auth"."uid"() = "user_id"));



CREATE POLICY "Users can create orders" ON "public"."orders" FOR INSERT TO "authenticated" WITH CHECK (("auth"."uid"() = "user_id"));



CREATE POLICY "Users can create payment intents" ON "public"."payment_intents" FOR INSERT TO "authenticated" WITH CHECK (("auth"."uid"() = "user_id"));



CREATE POLICY "Users can create review" ON "public"."reviews" FOR INSERT TO "authenticated" WITH CHECK (("auth"."uid"() = "user_id"));



CREATE POLICY "Users can delete own addresses" ON "public"."shipping_addresses" FOR DELETE TO "authenticated" USING (("auth"."uid"() = "user_id"));



CREATE POLICY "Users can delete their cart items" ON "public"."cart_items" FOR DELETE USING (("auth"."uid"() = "user_id"));



CREATE POLICY "Users can delete their orders" ON "public"."orders" FOR DELETE USING (("auth"."uid"() = "user_id"));



CREATE POLICY "Users can delete their review" ON "public"."reviews" FOR DELETE USING (("auth"."uid"() = "user_id"));



CREATE POLICY "Users can delete their wishlist items" ON "public"."wishlist" FOR DELETE TO "authenticated" USING (("auth"."uid"() = "user_id"));



CREATE POLICY "Users can insert order items" ON "public"."order_items" FOR INSERT TO "authenticated" WITH CHECK ((EXISTS ( SELECT 1
   FROM "public"."orders" "o"
  WHERE (("o"."id" = "order_items"."order_id") AND ("o"."user_id" = "auth"."uid"())))));



CREATE POLICY "Users can insert own addresses" ON "public"."shipping_addresses" FOR INSERT TO "authenticated" WITH CHECK (("auth"."uid"() = "user_id"));



CREATE POLICY "Users can read only approved reviews" ON "public"."reviews" FOR SELECT USING ((("status" = 'approved'::"text") OR ("auth"."role"() = 'admin'::"text") OR ("auth"."uid"() = "user_id")));



CREATE POLICY "Users can read own addresses" ON "public"."shipping_addresses" FOR SELECT TO "authenticated" USING (("auth"."uid"() = "user_id"));



CREATE POLICY "Users can read their own profile" ON "public"."profiles" FOR SELECT USING (("auth"."uid"() = "id"));



CREATE POLICY "Users can update own addresses" ON "public"."shipping_addresses" FOR UPDATE TO "authenticated" USING (("auth"."uid"() = "user_id")) WITH CHECK (("auth"."uid"() = "user_id"));



CREATE POLICY "Users can update their cart" ON "public"."cart_items" FOR UPDATE USING (("auth"."uid"() = "user_id"));



CREATE POLICY "Users can update their orders" ON "public"."orders" FOR UPDATE USING (("auth"."uid"() = "user_id"));



CREATE POLICY "Users can update their own profile" ON "public"."profiles" FOR UPDATE USING (("auth"."uid"() = "id"));



CREATE POLICY "Users can update their review" ON "public"."reviews" FOR UPDATE USING (("auth"."uid"() = "user_id"));



CREATE POLICY "Users can view order items" ON "public"."order_items" FOR SELECT TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."orders" "o"
  WHERE (("o"."id" = "order_items"."order_id") AND ("o"."user_id" = "auth"."uid"())))));



CREATE POLICY "Users can view their cart" ON "public"."cart_items" FOR SELECT TO "authenticated" USING (("auth"."uid"() = "user_id"));



CREATE POLICY "Users can view their orders" ON "public"."orders" FOR SELECT TO "authenticated" USING (("auth"."uid"() = "user_id"));



CREATE POLICY "Users can view their own payments" ON "public"."payment_intents" FOR SELECT TO "authenticated" USING (("auth"."uid"() = "user_id"));



CREATE POLICY "Users can view their wishlist" ON "public"."wishlist" FOR SELECT TO "authenticated" USING (("auth"."uid"() = "user_id"));



CREATE POLICY "Users cannot manually update payments" ON "public"."payment_intents" FOR UPDATE TO "authenticated" USING (false);



CREATE POLICY "Users delete review images" ON "public"."review_images" FOR DELETE USING ((EXISTS ( SELECT 1
   FROM "public"."reviews" "r"
  WHERE (("r"."id" = "review_images"."review_id") AND ("r"."user_id" = "auth"."uid"())))));



ALTER TABLE "public"."cart_items" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."delivery_jobs" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."order_items" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."orders" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."payment_intents" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."product_images" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."products" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."profiles" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."review_images" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."reviews" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."shipping_addresses" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."wishlist" ENABLE ROW LEVEL SECURITY;




ALTER PUBLICATION "supabase_realtime" OWNER TO "postgres";


GRANT USAGE ON SCHEMA "public" TO "postgres";
GRANT USAGE ON SCHEMA "public" TO "anon";
GRANT USAGE ON SCHEMA "public" TO "authenticated";
GRANT USAGE ON SCHEMA "public" TO "service_role";

























































































































































GRANT ALL ON FUNCTION "public"."admin_add_stock"("p_id" "uuid", "p_quantity" integer) TO "anon";
GRANT ALL ON FUNCTION "public"."admin_add_stock"("p_id" "uuid", "p_quantity" integer) TO "authenticated";
GRANT ALL ON FUNCTION "public"."admin_add_stock"("p_id" "uuid", "p_quantity" integer) TO "service_role";



GRANT ALL ON FUNCTION "public"."admin_assign_delivery"("p_order_id" "uuid", "p_delivery_user_id" "uuid") TO "anon";
GRANT ALL ON FUNCTION "public"."admin_assign_delivery"("p_order_id" "uuid", "p_delivery_user_id" "uuid") TO "authenticated";
GRANT ALL ON FUNCTION "public"."admin_assign_delivery"("p_order_id" "uuid", "p_delivery_user_id" "uuid") TO "service_role";



GRANT ALL ON FUNCTION "public"."admin_delete_product"("p_id" "uuid") TO "anon";
GRANT ALL ON FUNCTION "public"."admin_delete_product"("p_id" "uuid") TO "authenticated";
GRANT ALL ON FUNCTION "public"."admin_delete_product"("p_id" "uuid") TO "service_role";



GRANT ALL ON FUNCTION "public"."admin_get_dashboard_stats"() TO "anon";
GRANT ALL ON FUNCTION "public"."admin_get_dashboard_stats"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."admin_get_dashboard_stats"() TO "service_role";



GRANT ALL ON FUNCTION "public"."admin_get_low_stock"() TO "anon";
GRANT ALL ON FUNCTION "public"."admin_get_low_stock"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."admin_get_low_stock"() TO "service_role";



GRANT ALL ON FUNCTION "public"."admin_update_order_status"("p_order_id" "uuid", "p_status" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."admin_update_order_status"("p_order_id" "uuid", "p_status" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."admin_update_order_status"("p_order_id" "uuid", "p_status" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."admin_update_order_status"("p_order_id" "uuid", "p_status" "public"."order_status") TO "anon";
GRANT ALL ON FUNCTION "public"."admin_update_order_status"("p_order_id" "uuid", "p_status" "public"."order_status") TO "authenticated";
GRANT ALL ON FUNCTION "public"."admin_update_order_status"("p_order_id" "uuid", "p_status" "public"."order_status") TO "service_role";



GRANT ALL ON FUNCTION "public"."admin_update_review_status"("p_review_id" "uuid", "p_status" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."admin_update_review_status"("p_review_id" "uuid", "p_status" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."admin_update_review_status"("p_review_id" "uuid", "p_status" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."admin_upsert_product"("p_id" "uuid", "p_name" "text", "p_description" "text", "p_type" "text", "p_category" "text", "p_price" numeric, "p_stock" integer, "p_featured" boolean, "p_main_image" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."admin_upsert_product"("p_id" "uuid", "p_name" "text", "p_description" "text", "p_type" "text", "p_category" "text", "p_price" numeric, "p_stock" integer, "p_featured" boolean, "p_main_image" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."admin_upsert_product"("p_id" "uuid", "p_name" "text", "p_description" "text", "p_type" "text", "p_category" "text", "p_price" numeric, "p_stock" integer, "p_featured" boolean, "p_main_image" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."checkout_cart"("p_user_id" "uuid") TO "anon";
GRANT ALL ON FUNCTION "public"."checkout_cart"("p_user_id" "uuid") TO "authenticated";
GRANT ALL ON FUNCTION "public"."checkout_cart"("p_user_id" "uuid") TO "service_role";



GRANT ALL ON FUNCTION "public"."checkout_cart"("p_user_id" "uuid", "p_address_id" "uuid", "p_requested_delivery_at" timestamp with time zone) TO "anon";
GRANT ALL ON FUNCTION "public"."checkout_cart"("p_user_id" "uuid", "p_address_id" "uuid", "p_requested_delivery_at" timestamp with time zone) TO "authenticated";
GRANT ALL ON FUNCTION "public"."checkout_cart"("p_user_id" "uuid", "p_address_id" "uuid", "p_requested_delivery_at" timestamp with time zone) TO "service_role";



GRANT ALL ON FUNCTION "public"."create_payment_intent"("p_order_id" "uuid") TO "anon";
GRANT ALL ON FUNCTION "public"."create_payment_intent"("p_order_id" "uuid") TO "authenticated";
GRANT ALL ON FUNCTION "public"."create_payment_intent"("p_order_id" "uuid") TO "service_role";



GRANT ALL ON FUNCTION "public"."handle_new_user"() TO "anon";
GRANT ALL ON FUNCTION "public"."handle_new_user"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."handle_new_user"() TO "service_role";



GRANT ALL ON FUNCTION "public"."is_admin"() TO "anon";
GRANT ALL ON FUNCTION "public"."is_admin"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."is_admin"() TO "service_role";



GRANT ALL ON FUNCTION "public"."mock_payment_fail"("p_intent_id" "uuid") TO "anon";
GRANT ALL ON FUNCTION "public"."mock_payment_fail"("p_intent_id" "uuid") TO "authenticated";
GRANT ALL ON FUNCTION "public"."mock_payment_fail"("p_intent_id" "uuid") TO "service_role";



GRANT ALL ON FUNCTION "public"."mock_payment_success"("p_intent_id" "uuid") TO "anon";
GRANT ALL ON FUNCTION "public"."mock_payment_success"("p_intent_id" "uuid") TO "authenticated";
GRANT ALL ON FUNCTION "public"."mock_payment_success"("p_intent_id" "uuid") TO "service_role";



GRANT ALL ON FUNCTION "public"."rider_update_delivery_status"("p_job_id" "uuid", "p_status" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."rider_update_delivery_status"("p_job_id" "uuid", "p_status" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."rider_update_delivery_status"("p_job_id" "uuid", "p_status" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."set_delivered_timestamp"() TO "anon";
GRANT ALL ON FUNCTION "public"."set_delivered_timestamp"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."set_delivered_timestamp"() TO "service_role";



GRANT ALL ON FUNCTION "public"."set_timestamp"() TO "anon";
GRANT ALL ON FUNCTION "public"."set_timestamp"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."set_timestamp"() TO "service_role";



GRANT ALL ON FUNCTION "public"."set_updated_at"() TO "anon";
GRANT ALL ON FUNCTION "public"."set_updated_at"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."set_updated_at"() TO "service_role";



GRANT ALL ON FUNCTION "public"."sync_order_delivery_status"() TO "anon";
GRANT ALL ON FUNCTION "public"."sync_order_delivery_status"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."sync_order_delivery_status"() TO "service_role";



GRANT ALL ON FUNCTION "public"."update_updated_at"() TO "anon";
GRANT ALL ON FUNCTION "public"."update_updated_at"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."update_updated_at"() TO "service_role";


















GRANT ALL ON TABLE "public"."cart_items" TO "anon";
GRANT ALL ON TABLE "public"."cart_items" TO "authenticated";
GRANT ALL ON TABLE "public"."cart_items" TO "service_role";



GRANT ALL ON SEQUENCE "public"."cart_items_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."cart_items_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."cart_items_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."delivery_jobs" TO "anon";
GRANT ALL ON TABLE "public"."delivery_jobs" TO "authenticated";
GRANT ALL ON TABLE "public"."delivery_jobs" TO "service_role";



GRANT ALL ON TABLE "public"."order_items" TO "anon";
GRANT ALL ON TABLE "public"."order_items" TO "authenticated";
GRANT ALL ON TABLE "public"."order_items" TO "service_role";



GRANT ALL ON SEQUENCE "public"."order_items_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."order_items_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."order_items_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."orders" TO "anon";
GRANT ALL ON TABLE "public"."orders" TO "authenticated";
GRANT ALL ON TABLE "public"."orders" TO "service_role";



GRANT ALL ON TABLE "public"."payment_intents" TO "anon";
GRANT ALL ON TABLE "public"."payment_intents" TO "authenticated";
GRANT ALL ON TABLE "public"."payment_intents" TO "service_role";



GRANT ALL ON TABLE "public"."product_images" TO "anon";
GRANT ALL ON TABLE "public"."product_images" TO "authenticated";
GRANT ALL ON TABLE "public"."product_images" TO "service_role";



GRANT ALL ON TABLE "public"."products" TO "anon";
GRANT ALL ON TABLE "public"."products" TO "authenticated";
GRANT ALL ON TABLE "public"."products" TO "service_role";



GRANT ALL ON TABLE "public"."profiles" TO "anon";
GRANT ALL ON TABLE "public"."profiles" TO "authenticated";
GRANT ALL ON TABLE "public"."profiles" TO "service_role";



GRANT ALL ON TABLE "public"."review_images" TO "anon";
GRANT ALL ON TABLE "public"."review_images" TO "authenticated";
GRANT ALL ON TABLE "public"."review_images" TO "service_role";



GRANT ALL ON TABLE "public"."reviews" TO "anon";
GRANT ALL ON TABLE "public"."reviews" TO "authenticated";
GRANT ALL ON TABLE "public"."reviews" TO "service_role";



GRANT ALL ON TABLE "public"."shipping_addresses" TO "anon";
GRANT ALL ON TABLE "public"."shipping_addresses" TO "authenticated";
GRANT ALL ON TABLE "public"."shipping_addresses" TO "service_role";



GRANT ALL ON TABLE "public"."wishlist" TO "anon";
GRANT ALL ON TABLE "public"."wishlist" TO "authenticated";
GRANT ALL ON TABLE "public"."wishlist" TO "service_role";



GRANT ALL ON SEQUENCE "public"."wishlist_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."wishlist_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."wishlist_id_seq" TO "service_role";









ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON SEQUENCES TO "postgres";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON SEQUENCES TO "anon";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON SEQUENCES TO "authenticated";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON SEQUENCES TO "service_role";






ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON FUNCTIONS TO "postgres";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON FUNCTIONS TO "anon";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON FUNCTIONS TO "authenticated";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON FUNCTIONS TO "service_role";






ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON TABLES TO "postgres";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON TABLES TO "anon";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON TABLES TO "authenticated";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON TABLES TO "service_role";































