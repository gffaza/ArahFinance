"use client";

import { ChartNoAxesCombined, House, Menu, Plus, Wallet } from "lucide-react";
import Link from "next/link";
import { usePathname } from "next/navigation";

import { cn } from "@/lib/utils";

const items = [
  { href: "/", label: "Beranda", icon: House },
  { href: "/portofolio", label: "Portofolio", icon: Wallet },
  { href: "/pasar", label: "Pasar", icon: ChartNoAxesCombined },
  { href: "/lainnya", label: "Lainnya", icon: Menu },
] as const;

function isActive(href: (typeof items)[number]["href"], pathname: string) {
  if (href === "/") {
    return pathname === "/";
  }

  if (href === "/lainnya") {
    return pathname === "/lainnya" || pathname.startsWith("/lainnya/");
  }

  return pathname === href || pathname.startsWith(`${href}/`);
}

export function BottomNav() {
  const pathname = usePathname();
  const keputusanActive = pathname === "/keputusan";

  return (
    <nav
      aria-label="Navigasi utama"
      className="fixed bottom-0 left-1/2 z-40 w-full max-w-[480px] -translate-x-1/2 border-t bg-background pb-[env(safe-area-inset-bottom)]"
    >
      <div className="grid h-16 grid-cols-5 items-end px-1">
        <NavItem item={items[0]} active={isActive(items[0].href, pathname)} />
        <NavItem item={items[1]} active={isActive(items[1].href, pathname)} />
        <div className="flex justify-center">
          <Link
            href="/keputusan"
            aria-label="Catat keputusan"
            aria-current={keputusanActive ? "page" : undefined}
            className={cn(
              "mb-3 flex size-14 items-center justify-center rounded-full bg-primary text-primary-foreground shadow-md",
              "focus-visible:ring-3 focus-visible:ring-ring/50 focus-visible:outline-none",
              keputusanActive ? "ring-3 ring-ring/50" : null,
            )}
          >
            <Plus className="size-6" aria-hidden />
          </Link>
        </div>
        <NavItem item={items[2]} active={isActive(items[2].href, pathname)} />
        <NavItem item={items[3]} active={isActive(items[3].href, pathname)} />
      </div>
    </nav>
  );
}

function NavItem({
  item,
  active,
}: {
  item: (typeof items)[number];
  active: boolean;
}) {
  const Icon = item.icon;

  return (
    <Link
      href={item.href}
      aria-current={active ? "page" : undefined}
      className={cn(
        "flex min-h-11 flex-col items-center justify-center gap-0.5 rounded-lg px-1 text-[11px] font-medium",
        active ? "text-primary" : "text-muted-foreground",
      )}
    >
      <Icon className="size-5" aria-hidden />
      {item.label}
    </Link>
  );
}
