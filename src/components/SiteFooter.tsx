import { Link } from "@tanstack/react-router";
import { Zap, Phone, Mail, MapPin } from "lucide-react";

export function SiteFooter() {
  return (
    <footer className="mt-24 border-t border-border bg-primary text-primary-foreground">
      <div className="mx-auto grid max-w-7xl gap-10 px-4 py-14 md:grid-cols-4 md:px-6">
        <div>
          <div className="flex items-center gap-2 font-display text-lg font-bold">
            <span className="grid h-9 w-9 place-items-center rounded-lg bg-background text-foreground">
              <Zap className="h-5 w-5 text-accent" />
            </span>
            Aston Electronics
          </div>
          <p className="mt-3 text-sm text-primary-foreground/70">
            Kenya's trusted source for premium mobile accessories. Fast delivery, fair prices.
          </p>
        </div>
        <div>
          <h4 className="font-display text-sm font-semibold uppercase tracking-wider">Shop</h4>
          <ul className="mt-3 space-y-2 text-sm text-primary-foreground/70">
            <li>
              <Link to="/shop" className="hover:text-accent">
                All products
              </Link>
            </li>
            <li>
              <Link to="/shop" search={{ category: "cases" }} className="hover:text-accent">
                Phone cases
              </Link>
            </li>
            <li>
              <Link to="/shop" search={{ category: "chargers" }} className="hover:text-accent">
                Chargers
              </Link>
            </li>
            <li>
              <Link to="/shop" search={{ category: "audio" }} className="hover:text-accent">
                Audio
              </Link>
            </li>
          </ul>
        </div>
        <div>
          <h4 className="font-display text-sm font-semibold uppercase tracking-wider">Company</h4>
          <ul className="mt-3 space-y-2 text-sm text-primary-foreground/70">
            <li>
              <Link to="/about" className="hover:text-accent">
                About us
              </Link>
            </li>
            <li>
              <Link to="/contact" className="hover:text-accent">
                Contact
              </Link>
            </li>
            <li>
              <Link to="/auth" className="hover:text-accent">
                Sign in
              </Link>
            </li>
          </ul>
        </div>
        <div>
          <h4 className="font-display text-sm font-semibold uppercase tracking-wider">Reach us</h4>
          <ul className="mt-3 space-y-2 text-sm text-primary-foreground/70">
            <li className="flex items-center gap-2">
              <Phone className="h-4 w-4 text-accent" /> 0795 658 292
            </li>
            <li className="flex items-center gap-2">
              <Mail className="h-4 w-4 text-accent" /> sales@astonelectronics.co.ke
            </li>
            <li className="flex items-center gap-2">
              <MapPin className="h-4 w-4 text-accent" /> Naivasha, Kenya
            </li>
          </ul>
        </div>
      </div>
      <div className="border-t border-primary-foreground/10 py-5 text-center text-xs text-primary-foreground/60">
        © {new Date().getFullYear()} Aston Electronics. All rights reserved.
      </div>
    </footer>
  );
}
