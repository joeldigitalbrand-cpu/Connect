import type { Metadata } from 'next';
import './globals.css';
export const metadata: Metadata = { title: 'AllConnect | Find services. Sell skills. Grow together.', description: 'A marketplace connecting customers with verified service providers and digital products.' };
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) { return <html lang="en"><body>{children}</body></html>; }
