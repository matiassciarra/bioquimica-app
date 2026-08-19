import type { Metadata } from "next";
import { Inter } from "next/font/google";
import "./globals.css";

const inter = Inter({ subsets: ["latin"] });

export const metadata: Metadata = {
  title: "Laboratorio Ranalli - Presupuestos",
  description: "Sistema de presupuestación rápida para prácticas bioquímicas",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="es">
      <body className={inter.className}>
        <div className="min-h-screen bg-slate-50 text-slate-900">
          <header className="bg-sky-700 text-white p-4 md:p-6 shadow-md">
            <div className="max-w-5xl mx-auto flex flex-col md:flex-row items-start md:items-center justify-between gap-2">
              <div>
                <h1 className="text-2xl md:text-3xl font-extrabold tracking-tight">Laboratorio Dra. Rebeca Ranalli</h1>
                <p className="text-sky-100 text-lg">MP 3888</p>
              </div>
            </div>
          </header>
          
          <main className="max-w-5xl mx-auto p-4 md:p-6 mt-4">
            {children}
          </main>
        </div>
      </body>
    </html>
  );
}
