import { createFileRoute } from "@tanstack/react-router";
import { Phone, Mail, MapPin, MessageCircle } from "lucide-react";
import { Button } from "@/components/ui/button";
import { SiteHeader } from "@/components/SiteHeader";
import { SiteFooter } from "@/components/SiteFooter";

export const Route = createFileRoute("/contact")({
  head: () => ({
    meta: [
      { title: "Contact — Aston Electronics Kenya" },
      {
        name: "description",
        content: "Get in touch with Aston Electronics. WhatsApp, phone or email.",
      },
    ],
  }),
  component: ContactPage,
});

function ContactPage() {
  return (
    <div className="min-h-screen bg-background">
      <SiteHeader />
      <div className="mx-auto max-w-5xl px-4 py-14 md:px-6">
        <h1 className="font-display text-3xl font-bold md:text-4xl">Talk to us</h1>
        <p className="mt-2 text-muted-foreground">
          We reply fast — usually within an hour during business hours.
        </p>

        <div className="mt-8 grid gap-4 md:grid-cols-2">
          <a
            href="https://wa.me/254795658292"
            target="_blank"
            rel="noreferrer"
            className="group rounded-2xl border-2 border-border bg-card p-6 transition-all hover:border-accent hover:shadow-[var(--shadow-glow)]"
          >
            <div className="grid h-12 w-12 place-items-center rounded-xl bg-success text-success-foreground">
              <MessageCircle className="h-6 w-6" />
            </div>
            <h3 className="mt-4 font-display text-lg font-bold">WhatsApp</h3>
            <p className="mt-1 text-sm text-muted-foreground">
              Fastest way to reach us. Tap to start a chat.
            </p>
            <p className="mt-3 font-semibold text-accent group-hover:underline">0795 658 292 →</p>
          </a>
          <a
            href="tel:+254795658292"
            className="group rounded-2xl border-2 border-border bg-card p-6 transition-all hover:border-accent hover:shadow-[var(--shadow-glow)]"
          >
            <div className="grid h-12 w-12 place-items-center rounded-xl bg-primary text-primary-foreground">
              <Phone className="h-6 w-6" />
            </div>
            <h3 className="mt-4 font-display text-lg font-bold">Call us</h3>
            <p className="mt-1 text-sm text-muted-foreground">Mon–Sat, 8am–7pm</p>
            <p className="mt-3 font-semibold text-accent group-hover:underline">0795 658 292</p>
          </a>
          <a
            href="mailto:sales@astonelectronics.co.ke"
            className="group rounded-2xl border-2 border-border bg-card p-6 transition-all hover:border-accent"
          >
            <div className="grid h-12 w-12 place-items-center rounded-xl bg-accent text-accent-foreground">
              <Mail className="h-6 w-6" />
            </div>
            <h3 className="mt-4 font-display text-lg font-bold">Email</h3>
            <p className="mt-1 text-sm text-muted-foreground">
              For order issues & wholesale inquiries.
            </p>
            <p className="mt-3 font-semibold text-accent group-hover:underline">
              sales@astonelectronics.co.ke
            </p>
          </a>
          <div className="rounded-2xl border-2 border-border bg-card p-6">
            <div className="grid h-12 w-12 place-items-center rounded-xl bg-secondary">
              <MapPin className="h-6 w-6" />
            </div>
            <h3 className="mt-4 font-display text-lg font-bold">Visit / pickup</h3>
            <p className="mt-1 text-sm text-muted-foreground">
              Naivasha — exact location shared on order.
            </p>
            <p className="mt-3 font-semibold">Naivasha, Kenya</p>
          </div>
        </div>
      </div>
      <SiteFooter />
    </div>
  );
}
