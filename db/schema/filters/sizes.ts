import { pgTable, text, integer, uuid } from "drizzle-orm/pg-core";
import { relations } from "drizzle-orm";
import { productVariants } from "../variants";

export const sizes = pgTable("sizes", {
  id: uuid("id").primaryKey().defaultRandom(),
  name: text("name").notNull(),
  slug: text("slug").notNull().unique(),
  sortOrder: integer("sort_order").notNull(),
});

export const sizesRelations = relations(sizes, ({ many }) => ({
  variants: many(productVariants),
}));

export type Size = typeof sizes.$inferSelect;
export type NewSize = typeof sizes.$inferInsert;
