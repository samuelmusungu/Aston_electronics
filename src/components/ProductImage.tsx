import { ImageIcon } from "lucide-react";

export type ProductImage = {
  image_url: string;
  alt_text?: string | null;
  sort_order?: number;
  is_primary?: boolean;
};

export type ProductWithImages = {
  name: string;
  image_url: string | null;
  product_images?: ProductImage[] | null;
};

export function getProductImage(product: ProductWithImages) {
  const gallery = product.product_images ?? [];
  const primary =
    gallery.find((image) => image.is_primary) ??
    [...gallery].sort((a, b) => (a.sort_order ?? 0) - (b.sort_order ?? 0))[0];

  return primary?.image_url ?? product.image_url;
}

export function ProductImageContainer({
  product,
  className = "",
  imageClassName = "",
  loading = "lazy",
}: {
  product: ProductWithImages;
  className?: string;
  imageClassName?: string;
  loading?: "eager" | "lazy";
}) {
  const imageUrl = getProductImage(product);

  return (
    <div className={`relative overflow-hidden bg-secondary ${className}`}>
      {imageUrl ? (
        <img
          src={imageUrl}
          alt={
            product.product_images?.find((image) => image.image_url === imageUrl)?.alt_text ??
            product.name
          }
          loading={loading}
          className={`h-full w-full object-cover ${imageClassName}`}
        />
      ) : (
        <div className="absolute inset-0 grid place-items-center text-muted-foreground/45">
          <ImageIcon className="h-10 w-10" aria-hidden="true" />
        </div>
      )}
      <div className="absolute inset-0 grid place-items-center text-5xl font-bold text-muted-foreground/10">
        {product.name.charAt(0)}
      </div>
    </div>
  );
}
