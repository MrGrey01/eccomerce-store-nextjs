"use client"

import { useState } from "react"
import { Search, ChevronDown } from "lucide-react"
import { Input } from "@/components/ui/input"
import { Checkbox } from "@/components/ui/checkbox"
import { Label } from "@/components/ui/label"
import { Slider } from "@/components/ui/slider"
import {
  Collapsible,
  CollapsibleContent,
  CollapsibleTrigger,
} from "@/components/ui/collapsible"
import { cn } from "@/lib/utils"

interface FiltersProps {
  searchQuery: string
  onSearchChange: (query: string) => void
  selectedCategories: string[]
  onCategoryChange: (categories: string[]) => void
  priceRange: [number, number]
  onPriceChange: (range: [number, number]) => void
  selectedRatings: number[]
  onRatingChange: (ratings: number[]) => void
}

const categories = [
  "All Categories",
  "Electronics",
  "Clothing",
  "Home & Garden",
  "Sports",
  "Books",
  "Toys",
  "Beauty",
]

export function ProductsFilters({
  searchQuery,
  onSearchChange,
  selectedCategories,
  onCategoryChange,
  priceRange,
  onPriceChange,
  selectedRatings,
  onRatingChange,
}: FiltersProps) {
  const [openSections, setOpenSections] = useState<Record<string, boolean>>({
    categories: true,
    price: true,
    rating: true,
  })

  const toggleSection = (section: string) => {
    setOpenSections((prev) => ({
      ...prev,
      [section]: !prev[section],
    }))
  }

  const handleCategoryToggle = (category: string) => {
    if (category === "All Categories") {
      onCategoryChange([])
      return
    }
    
    if (selectedCategories.includes(category)) {
      onCategoryChange(selectedCategories.filter((c) => c !== category))
    } else {
      onCategoryChange([...selectedCategories, category])
    }
  }

  const handleRatingToggle = (rating: number) => {
    if (selectedRatings.includes(rating)) {
      onRatingChange(selectedRatings.filter((r) => r !== rating))
    } else {
      onRatingChange([...selectedRatings, rating])
    }
  }

  return (
    <aside className="w-full space-y-6">
      <h2 className="text-lg font-semibold text-foreground">Filter Products</h2>

      {/* Search */}
      <div className="relative">
        <Search className="absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-muted-foreground" />
        <Input
          type="text"
          placeholder="Search..."
          value={searchQuery}
          onChange={(e) => onSearchChange(e.target.value)}
          className="pl-9 bg-input border-border"
        />
      </div>

      {/* Categories */}
      <Collapsible
        open={openSections.categories}
        onOpenChange={() => toggleSection("categories")}
      >
        <CollapsibleTrigger className="flex w-full items-center justify-between py-2 text-sm font-medium text-foreground hover:text-muted-foreground transition-colors">
          <span>Category</span>
          <ChevronDown
            className={cn(
              "h-4 w-4 transition-transform",
              openSections.categories && "rotate-180"
            )}
          />
        </CollapsibleTrigger>
        <CollapsibleContent className="space-y-3 pt-2">
          {categories.map((category) => (
            <div key={category} className="flex items-center gap-3">
              <Checkbox
                id={category}
                checked={
                  category === "All Categories"
                    ? selectedCategories.length === 0
                    : selectedCategories.includes(category)
                }
                onCheckedChange={() => handleCategoryToggle(category)}
              />
              <Label
                htmlFor={category}
                className={cn(
                  "text-sm cursor-pointer transition-colors",
                  (category === "All Categories" && selectedCategories.length === 0) ||
                  selectedCategories.includes(category)
                    ? "text-foreground"
                    : "text-muted-foreground"
                )}
              >
                {category}
              </Label>
            </div>
          ))}
        </CollapsibleContent>
      </Collapsible>

      {/* Price Range */}
      <Collapsible
        open={openSections.price}
        onOpenChange={() => toggleSection("price")}
      >
        <CollapsibleTrigger className="flex w-full items-center justify-between py-2 text-sm font-medium text-foreground hover:text-muted-foreground transition-colors">
          <span>Price Range</span>
          <ChevronDown
            className={cn(
              "h-4 w-4 transition-transform",
              openSections.price && "rotate-180"
            )}
          />
        </CollapsibleTrigger>
        <CollapsibleContent className="space-y-4 pt-4">
          <Slider
            value={priceRange}
            onValueChange={(value) => onPriceChange(value as [number, number])}
            max={1000}
            min={0}
            step={10}
            className="w-full"
          />
          <div className="flex items-center justify-between text-sm text-muted-foreground">
            <span>${priceRange[0]}</span>
            <span>${priceRange[1]}</span>
          </div>
        </CollapsibleContent>
      </Collapsible>

      {/* Rating */}
      <Collapsible
        open={openSections.rating}
        onOpenChange={() => toggleSection("rating")}
      >
        <CollapsibleTrigger className="flex w-full items-center justify-between py-2 text-sm font-medium text-foreground hover:text-muted-foreground transition-colors">
          <span>Rating</span>
          <ChevronDown
            className={cn(
              "h-4 w-4 transition-transform",
              openSections.rating && "rotate-180"
            )}
          />
        </CollapsibleTrigger>
        <CollapsibleContent className="space-y-3 pt-2">
          {[4, 3, 2, 1].map((rating) => (
            <div key={rating} className="flex items-center gap-3">
              <Checkbox
                id={`rating-${rating}`}
                checked={selectedRatings.includes(rating)}
                onCheckedChange={() => handleRatingToggle(rating)}
              />
              <Label
                htmlFor={`rating-${rating}`}
                className={cn(
                  "text-sm cursor-pointer flex items-center gap-1 transition-colors",
                  selectedRatings.includes(rating)
                    ? "text-foreground"
                    : "text-muted-foreground"
                )}
              >
                {rating}+ Stars
              </Label>
            </div>
          ))}
        </CollapsibleContent>
      </Collapsible>
    </aside>
  )
}
