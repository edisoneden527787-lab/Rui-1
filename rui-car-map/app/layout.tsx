import type { Metadata, Viewport } from 'next';
import 'maplibre-gl/dist/maplibre-gl.css';
import './globals.css';

export const metadata: Metadata = { title: 'Rui Car Map — Automotive Photography Community', description: '探索世界各地的汽車攝影與目擊紀錄。', applicationName: 'Rui Car Map', manifest: '/manifest.webmanifest' };
export const viewport: Viewport = { themeColor: '#090909', width: 'device-width', initialScale: 1 };
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) { return <html lang="zh-TW"><body>{children}</body></html>; }
