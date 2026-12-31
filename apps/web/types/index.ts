export type Product = {
  id: string;
  name: string;
  price: number;
  description: string | null;
  image_url: string;
  is_active: boolean;
  deleted_at: string | null;
  sort_order: number;
  created_at: string;
  updated_at: string;
};

export type StoreSettings = {
  id: number;
  store_name: string;
  tagline: string | null;
  whatsapp_number: string;
  cover_url: string | null;
  theme: "clean" | "warm" | "dark";
  promo_caption: string | null;
  updated_at: string;
};
