import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "etalase-app",
  description: "Katalog toko sederhana",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="id">
      <body>{children}</body>
    </html>
  );
}
