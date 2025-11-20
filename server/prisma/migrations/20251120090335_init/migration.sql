-- CreateEnum
CREATE TYPE "OrderPlatform" AS ENUM ('All', 'Mobile App', 'Website', 'Self Order', 'Offline Store');

-- CreateEnum
CREATE TYPE "OrderType" AS ENUM ('All', 'Dine In', 'Pickup', 'Delivery', 'Takeaway', 'Reservation');

-- CreateTable
CREATE TABLE "products" (
    "id" TEXT NOT NULL,
    "productName" TEXT NOT NULL,
    "sku" TEXT,
    "categories" TEXT NOT NULL,
    "product_weight" TEXT,
    "stock" INTEGER NOT NULL DEFAULT 0,
    "minimum_stock" INTEGER NOT NULL DEFAULT 0,
    "cost_price" INTEGER NOT NULL DEFAULT 0,
    "base_price" INTEGER NOT NULL DEFAULT 0,
    "profit_estimate" INTEGER NOT NULL DEFAULT 0,
    "description" TEXT NOT NULL,
    "order_platform" "OrderPlatform" NOT NULL,
    "order_type" "OrderType" NOT NULL,
    "product_image" TEXT NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "products_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "product_variant_types" (
    "id" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "name" TEXT NOT NULL,
    "product_id" TEXT NOT NULL,
    "allow_multiple_selection" BOOLEAN NOT NULL DEFAULT false,

    CONSTRAINT "product_variant_types_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "product_variants" (
    "id" TEXT NOT NULL,
    "product_id" TEXT NOT NULL,
    "variant_name" TEXT NOT NULL,
    "variant_type_id" TEXT NOT NULL,
    "additional_price" INTEGER NOT NULL DEFAULT 0,
    "Stock" INTEGER NOT NULL DEFAULT 0,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "product_variants_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "price_adjustments" (
    "id" TEXT NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,
    "product_id" TEXT NOT NULL,
    "cost_price" INTEGER NOT NULL DEFAULT 0,
    "base_price" INTEGER NOT NULL DEFAULT 0,
    "profit_estimate" INTEGER NOT NULL DEFAULT 0,
    "valid_from" TIMESTAMP(3) NOT NULL,
    "valid_to" TIMESTAMP(3),

    CONSTRAINT "price_adjustments_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "promotions" (
    "id" TEXT NOT NULL,
    "promotion_name" TEXT NOT NULL,
    "valid_from" TIMESTAMP(3) NOT NULL,
    "valid_to" TIMESTAMP(3),
    "is_active" BOOLEAN NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "promotions_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ProductDiscounts" (
    "id" TEXT NOT NULL,
    "promotion_id" TEXT NOT NULL,
    "product_id" TEXT NOT NULL,
    "price" DECIMAL(65,30) NOT NULL,
    "stock" INTEGER NOT NULL,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ProductDiscounts_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "products_sku_key" ON "products"("sku");

-- CreateIndex
CREATE INDEX "products_productName_sku_idx" ON "products"("productName", "sku");

-- CreateIndex
CREATE INDEX "product_variant_types_name_idx" ON "product_variant_types"("name");

-- CreateIndex
CREATE UNIQUE INDEX "product_variant_types_product_id_name_key" ON "product_variant_types"("product_id", "name");

-- CreateIndex
CREATE INDEX "product_variants_variant_name_idx" ON "product_variants"("variant_name");

-- CreateIndex
CREATE UNIQUE INDEX "product_variants_variant_name_variant_type_id_key" ON "product_variants"("variant_name", "variant_type_id");

-- CreateIndex
CREATE UNIQUE INDEX "price_adjustments_product_id_key" ON "price_adjustments"("product_id");

-- CreateIndex
CREATE INDEX "promotions_promotion_name_idx" ON "promotions"("promotion_name");

-- CreateIndex
CREATE UNIQUE INDEX "ProductDiscounts_promotion_id_product_id_key" ON "ProductDiscounts"("promotion_id", "product_id");

-- AddForeignKey
ALTER TABLE "product_variant_types" ADD CONSTRAINT "product_variant_types_product_id_fkey" FOREIGN KEY ("product_id") REFERENCES "products"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "product_variants" ADD CONSTRAINT "product_variants_product_id_fkey" FOREIGN KEY ("product_id") REFERENCES "products"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "product_variants" ADD CONSTRAINT "product_variants_variant_type_id_fkey" FOREIGN KEY ("variant_type_id") REFERENCES "product_variant_types"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "price_adjustments" ADD CONSTRAINT "price_adjustments_product_id_fkey" FOREIGN KEY ("product_id") REFERENCES "products"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ProductDiscounts" ADD CONSTRAINT "ProductDiscounts_promotion_id_fkey" FOREIGN KEY ("promotion_id") REFERENCES "promotions"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ProductDiscounts" ADD CONSTRAINT "ProductDiscounts_product_id_fkey" FOREIGN KEY ("product_id") REFERENCES "products"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
