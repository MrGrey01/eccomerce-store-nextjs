"use client"

import { useState, useMemo } from "react"
import { StoreHeader } from "@/components/store-header"
import { ProductsFilters } from "@/components/products-filters"
import { ProductsHeader } from "@/components/products-header"
import { ProductsGrid } from "@/components/products-grid"
import { Sheet, SheetContent, SheetHeader, SheetTitle } from "@/components/ui/sheet"
import type { Product } from "@/components/product-card"

// Sample product data
const sampleProducts: Product[] = [
  {
    id: "1",
    name: "Premium Wireless Headphones with Noise Cancellation",
    description: "High-quality audio with active noise cancellation",
    price: 249.99,
    originalPrice: 299.99,
    rating: 4.8,
    reviewCount: 1247,
    image: "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400&h=400&fit=crop",
    category: "Electronics",
    inStock: true,
    badge: "Best Seller",
  },
  {
    id: "2",
    name: "Classic Leather Jacket",
    description: "Genuine leather with modern fit",
    price: 189.99,
    rating: 4.5,
    reviewCount: 892,
    image: "https://images.unsplash.com/photo-1551028719-00167b16eac5?w=400&h=400&fit=crop",
    category: "Clothing",
    inStock: true,
  },
  {
    id: "3",
    name: "Smart Watch Series X",
    description: "Advanced health tracking and notifications",
    price: 399.99,
    originalPrice: 449.99,
    rating: 4.9,
    reviewCount: 2103,
    image: "https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400&h=400&fit=crop",
    category: "Electronics",
    inStock: true,
    badge: "New",
  },
  {
    id: "4",
    name: "Minimalist Desk Lamp",
    description: "Modern LED lamp with adjustable brightness",
    price: 79.99,
    rating: 4.3,
    reviewCount: 456,
    image: "https://images.unsplash.com/photo-1507473885765-e6ed057f782c?w=400&h=400&fit=crop",
    category: "Home & Garden",
    inStock: true,
  },
  {
    id: "5",
    name: "Professional Running Shoes",
    description: "Lightweight and responsive for athletes",
    price: 129.99,
    originalPrice: 159.99,
    rating: 4.7,
    reviewCount: 1834,
    image: "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400&h=400&fit=crop",
    category: "Sports",
    inStock: true,
  },
  {
    id: "6",
    name: "Bestselling Fiction Novel",
    description: "Award-winning story of adventure",
    price: 24.99,
    rating: 4.6,
    reviewCount: 3421,
    image: "https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=400&h=400&fit=crop",
    category: "Books",
    inStock: true,
  },
  {
    id: "7",
    name: "Wireless Earbuds Pro",
    description: "Crystal clear audio with long battery life",
    price: 149.99,
    originalPrice: 179.99,
    rating: 4.4,
    reviewCount: 987,
    image: "https://images.unsplash.com/photo-1590658268037-6bf12165a8df?w=400&h=400&fit=crop",
    category: "Electronics",
    inStock: true,
  },
  {
    id: "8",
    name: "Organic Face Serum",
    description: "Natural ingredients for radiant skin",
    price: 49.99,
    rating: 4.8,
    reviewCount: 2156,
    image: "https://images.unsplash.com/photo-1620916566398-39f1143ab7be?w=400&h=400&fit=crop",
    category: "Beauty",
    inStock: true,
    badge: "Organic",
  },
  {
    id: "9",
    name: "Building Blocks Set",
    description: "Creative play for kids ages 4+",
    price: 34.99,
    rating: 4.9,
    reviewCount: 1567,
    image: "https://images.unsplash.com/photo-1587654780291-39c9404d746b?w=400&h=400&fit=crop",
    category: "Toys",
    inStock: false,
  },
  {
    id: "10",
    name: "Vintage Denim Jacket",
    description: "Retro style with modern comfort",
    price: 99.99,
    originalPrice: 129.99,
    rating: 4.2,
    reviewCount: 634,
    image: "https://images.unsplash.com/photo-1576995853123-5a10305d93c0?w=400&h=400&fit=crop",
    category: "Clothing",
    inStock: true,
  },
  {
    id: "11",
    name: "Smart Home Speaker",
    description: "Voice-controlled with premium sound",
    price: 199.99,
    rating: 4.6,
    reviewCount: 1423,
    image: "https://images.unsplash.com/photo-1543512214-318c7553f230?w=400&h=400&fit=crop",
    category: "Electronics",
    inStock: true,
  },
  {
    id: "12",
    name: "Yoga Mat Premium",
    description: "Non-slip surface with cushioning",
    price: 59.99,
    rating: 4.5,
    reviewCount: 876,
    image: "https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?w=400&h=400&fit=crop",
    category: "Sports",
    inStock: true,
  },
]

export default function ProductsPage() {
  const [searchQuery, setSearchQuery] = useState("")
  const [selectedCategories, setSelectedCategories] = useState<string[]>([])
  const [priceRange, setPriceRange] = useState<[number, number]>([0, 1000])
  const [selectedRatings, setSelectedRatings] = useState<number[]>([])
  const [viewMode, setViewMode] = useState<"grid" | "list">("grid")
  const [sortBy, setSortBy] = useState("featured")
  const [mobileFiltersOpen, setMobileFiltersOpen] = useState(false)

  const filteredProducts = useMemo(() => {
    let filtered = [...sampleProducts]

    // Search filter
    if (searchQuery) {
      filtered = filtered.filter(
        (product) =>
          product.name.toLowerCase().includes(searchQuery.toLowerCase()) ||
          product.category.toLowerCase().includes(searchQuery.toLowerCase())
      )
    }

    // Category filter
    if (selectedCategories.length > 0) {
      filtered = filtered.filter((product) =>
        selectedCategories.includes(product.category)
      )
    }

    // Price filter
    filtered = filtered.filter(
      (product) =>
        product.price >= priceRange[0] && product.price <= priceRange[1]
    )

    // Rating filter
    if (selectedRatings.length > 0) {
      const minRating = Math.min(...selectedRatings)
      filtered = filtered.filter((product) => product.rating >= minRating)
    }

    // Sorting
    switch (sortBy) {
      case "price-low":
        filtered.sort((a, b) => a.price - b.price)
        break
      case "price-high":
        filtered.sort((a, b) => b.price - a.price)
        break
      case "rating":
        filtered.sort((a, b) => b.rating - a.rating)
        break
      case "newest":
        filtered.sort((a, b) => parseInt(b.id) - parseInt(a.id))
        break
      default:
        // Featured - keep original order
        break
    }

    return filtered
  }, [searchQuery, selectedCategories, priceRange, selectedRatings, sortBy])

  return (
    <div className="min-h-screen bg-background">
      <StoreHeader />

      <main className="container py-8">
        {/* Page Header */}
        <div className="mb-8">
          <h1 className="text-3xl font-bold tracking-tight text-foreground">
            All Products
          </h1>
          <p className="mt-2 text-muted-foreground">
            Discover our collection of premium products across all categories
          </p>
        </div>

        <div className="flex gap-8">
          {/* Desktop Filters Sidebar */}
          <div className="hidden w-64 shrink-0 lg:block">
            <ProductsFilters
              searchQuery={searchQuery}
              onSearchChange={setSearchQuery}
              selectedCategories={selectedCategories}
              onCategoryChange={setSelectedCategories}
              priceRange={priceRange}
              onPriceChange={setPriceRange}
              selectedRatings={selectedRatings}
              onRatingChange={setSelectedRatings}
            />
          </div>

          {/* Products Content */}
          <div className="flex-1">
            <ProductsHeader
              totalProducts={filteredProducts.length}
              viewMode={viewMode}
              onViewModeChange={setViewMode}
              sortBy={sortBy}
              onSortChange={setSortBy}
              onToggleMobileFilters={() => setMobileFiltersOpen(true)}
            />

            <div className="mt-6">
              <ProductsGrid products={filteredProducts} viewMode={viewMode} />
            </div>
          </div>
        </div>
      </main>

      {/* Mobile Filters Sheet */}
      <Sheet open={mobileFiltersOpen} onOpenChange={setMobileFiltersOpen}>
        <SheetContent side="left" className="w-80 bg-background">
          <SheetHeader>
            <SheetTitle>Filters</SheetTitle>
          </SheetHeader>
          <div className="mt-6">
            <ProductsFilters
              searchQuery={searchQuery}
              onSearchChange={setSearchQuery}
              selectedCategories={selectedCategories}
              onCategoryChange={setSelectedCategories}
              priceRange={priceRange}
              onPriceChange={setPriceRange}
              selectedRatings={selectedRatings}
              onRatingChange={setSelectedRatings}
            />
          </div>
        </SheetContent>
      </Sheet>
    </div>
  )
}
