# Alaska Fishing App - Complete URL & Data Extraction Guide

## 🎯 Purpose
This document provides ALL URLs from ADFG website and exactly what data to extract for building your web scraping to API system.

---

## 📋 Table of Contents
1. [Fishing Reports](#1-fishing-reports)
2. [Emergency Orders](#2-emergency-orders-critical)
3. [Fish Counts](#3-fish-counts)
4. [Stocking Data](#4-stocking-data)
5. [Regulations](#5-regulations)
6. [Species Information](#6-species-information)
7. [Boat Launches](#7-boat-launches)
8. [License Information](#8-license-information)
9. [Third-Party Data Sources](#9-third-party-data-sources)
10. [Scraping Schedule & Priorities](#10-scraping-schedule)

---

## 1. FISHING REPORTS

### 📍 API Endpoint
```
GET /api/fishing-reports
GET /api/fishing-reports/:region
GET /api/fishing-reports/:reportId
```

### 🔗 Source URLs

| Region | URL |
|--------|-----|
| **Main Landing** | https://www.adfg.alaska.gov/sf/FishingReports/ |
| **Region 1 - Southeast** | https://www.adfg.alaska.gov/sf/FishingReports/index.cfm?ADFG=R1.Home |
| **Region 2 - Southcentral** | https://www.adfg.alaska.gov/sf/FishingReports/index.cfm?ADFG=R2.Home |
| **Region 3 - Interior** | https://www.adfg.alaska.gov/sf/FishingReports/index.cfm?ADFG=R3.Home |
| **Region 4 - Southwest** | https://www.adfg.alaska.gov/sf/FishingReports/index.cfm?ADFG=R4.Home |
| **Region 5 - Arctic-Yukon-Kuskokwim** | https://www.adfg.alaska.gov/sf/FishingReports/index.cfm?ADFG=R5.Home |

### 📦 Data to Extract

```json
{
  "report_id": "string (generate: R2-2026-02-09-001)",
  "report_title": "string (e.g., 'Kenai River Fishing Report')",
  "publication_date": "ISO 8601 date (2026-02-09T00:00:00Z)",
  "last_updated": "ISO 8601 datetime",
  "region": {
    "code": "string (R1-R5)",
    "name": "string (Southeast, Southcentral, etc.)"
  },
  "author": "string (biologist name if available)",
  "water_bodies": [
    {
      "name": "string (Kenai River, Ship Creek, etc.)",
      "coordinates": {
        "latitude": "float",
        "longitude": "float"
      }
    }
  ],
  "target_species": ["Chinook Salmon", "Coho Salmon", "Rainbow Trout"],
  "catch_conditions": "string (excellent|good|fair|poor|slow)",
  "water_conditions": {
    "flow": "string (e.g., '3,500 cfs')",
    "temperature": "string (e.g., '38°F')",
    "clarity": "string (clear|stained|murky)",
    "level": "string (high|normal|low)"
  },
  "techniques": "string (recommended fishing techniques)",
  "gear_recommendations": "string (recommended gear/bait)",
  "recent_catch_success": "string (catch success description)",
  "full_report_text": "string (complete report text)",
  "related_emergency_orders": ["order_id_1", "order_id_2"],
  "report_url": "string (original ADFG URL)"
}
```

### 🎯 Scraping Instructions
1. **Parse HTML page** - Reports are in HTML format with consistent structure
2. **Extract metadata** - Title, date (often in header or first paragraph)
3. **Parse water body names** - Look for river/lake/creek names
4. **Extract species** - Parse mentions of fish species (salmon, trout, halibut, etc.)
5. **Identify conditions** - Look for keywords: "excellent", "good", "fair", "slow"
6. **Water conditions** - Parse flow rates (CFS), temperatures, clarity descriptions
7. **Generate coordinates** - Geocode water body names using Google Maps API
8. **Follow links** - Some reports may be summarized; click through for full text

### ⏰ Update Frequency
- **Peak Season (May-Sept):** Every 6 hours
- **Off Season (Oct-April):** Daily
- **Priority:** HIGH

---

## 2. EMERGENCY ORDERS (CRITICAL)

### 📍 API Endpoint
```
GET /api/emergency-orders
GET /api/emergency-orders/active
GET /api/emergency-orders/:region
GET /api/emergency-orders/:orderId
```

### 🔗 Source URLs

| Region | URL |
|--------|-----|
| **Main Landing** | https://www.adfg.alaska.gov/sf/EONR/ |
| **Region 1 - Southeast** | https://www.adfg.alaska.gov/sf/EONR/index.cfm?ADFG=region.R1 |
| **Region 2 - Southcentral** | https://www.adfg.alaska.gov/sf/EONR/index.cfm?ADFG=region.R2 |
| **Region 3 - Interior** | https://www.adfg.alaska.gov/sf/EONR/index.cfm?ADFG=region.R3 |
| **Region 4 - Southwest** | https://www.adfg.alaska.gov/sf/EONR/index.cfm?ADFG=region.R4 |
| **Region 5 - Arctic-Yukon-Kuskokwim** | https://www.adfg.alaska.gov/sf/EONR/index.cfm?ADFG=region.R5 |

### 📦 Data to Extract

```json
{
  "order_id": "string (e.g., '2-KS-1-26', '1-SE-2-26')",
  "order_number": "string (official order number)",
  "title": "string (order title/description)",
  "issue_date": "ISO 8601 datetime (when issued)",
  "effective_date": "ISO 8601 datetime (when takes effect)",
  "expiration_date": "ISO 8601 datetime or null (when expires)",
  "status": "string (ACTIVE|EXPIRED|SUPERSEDED|UPCOMING)",
  "region": {
    "code": "string (R1-R5)",
    "name": "string (region name)"
  },
  "fishery_type": "string (Sport|Personal Use|Subsistence|Commercial)",
  "affected_areas": [
    {
      "area_name": "string (Kenai River, Cook Inlet, etc.)",
      "area_code": "string (management area code)",
      "description": "string (detailed boundaries)",
      "coordinates": {
        "type": "Polygon",
        "coordinates": [[]]
      }
    }
  ],
  "species_affected": ["Chinook Salmon", "Coho Salmon"],
  "regulation_changes": {
    "is_closure": "boolean",
    "bag_limit_change": {
      "previous": "string or null",
      "new": "string"
    },
    "size_limit_change": {
      "previous": "string or null",
      "new": "string"
    },
    "gear_restrictions": "string",
    "other_changes": "string"
  },
  "summary": "string (brief 1-2 sentence summary)",
  "full_text": "string (complete order text)",
  "pdf_url": "string or null (URL to PDF attachment)",
  "pdf_content": "string (extracted text from PDF)",
  "supersedes_order": "string or null (previous order number)",
  "superseded_by": "string or null (new order number if superseded)",
  "related_orders": ["order_id_1", "order_id_2"],
  "order_url": "string (original ADFG URL)"
}
```

### 🎯 Scraping Instructions
1. **Parse order list** - Extract all orders from regional pages
2. **Extract order number** - Usually in format: [Region]-[Area]-[Number]-[Year]
3. **Parse dates carefully** - Look for "Effective Date", "Expires", "Issued"
4. **Determine status** - Check if current date is between effective and expiration
5. **Extract affected areas** - Parse water body names and management areas
6. **Identify changes** - Look for keywords: "closed", "bag limit", "restricted"
7. **Download PDFs** - If PDF link exists, download and extract text using PyPDF2
8. **Check for supersessions** - Look for text like "supersedes EO [number]"
9. **Compare with previous scrape** - Detect NEW orders and trigger push notifications

### ⚠️ Critical Features
- **Immediate notification** - When new order detected, trigger push notification
- **Compare previous data** - Store hash of order list to detect changes
- **Status calculation** - Auto-update status based on dates
- **Map affected areas** - Geocode area names for map overlay

### ⏰ Update Frequency
- **Every 30 minutes** (CRITICAL - Most important scraping task)
- **Priority:** CRITICAL
- **Notification Trigger:** Immediate push notification on new orders

---

## 3. FISH COUNTS

### 📍 API Endpoint
```
GET /api/fish-counts
GET /api/fish-counts/stations
GET /api/fish-counts/:stationId
GET /api/fish-counts/:stationId/history
```

### 🔗 Source URLs

| Data Source | URL |
|-------------|-----|
| **Main Fish Counts** | https://www.adfg.alaska.gov/sf/FishCounts/ |
| **Fish Counts Home** | https://www.adfg.alaska.gov/sf/FishCounts/index.cfm?ADFG=main.home |
| **Upper Cook Inlet** | http://www.adfg.alaska.gov/index.cfm?adfg=commercialbyareaucicatch.ucimain |
| **Copper River Escapement** | http://www.adfg.alaska.gov/index.cfm?adfg=commercialbyareacoppercatch.salmonescape |

### 📦 Data to Extract

```json
{
  "station_id": "string (e.g., 'kenai-soldotna-sonar')",
  "station_name": "string (Kenai River Sonar - Soldotna)",
  "location": {
    "water_body": "string (Kenai River)",
    "specific_location": "string (Soldotna)",
    "latitude": "float",
    "longitude": "float",
    "region": "string (Southcentral)",
    "region_code": "string (R2)"
  },
  "counting_method": "string (Weir|Sonar|Tower|Video)",
  "species": "string (Sockeye Salmon, Chinook Salmon, etc.)",
  "run_type": "string (Early Run|Late Run|Single Run)",
  "current_count": {
    "date": "ISO 8601 date (2026-07-15)",
    "daily_count": "integer (fish counted today)",
    "cumulative_count": "integer (total season count)",
    "last_updated": "ISO 8601 datetime"
  },
  "historical_data": [
    {
      "year": "integer (2025, 2024, etc.)",
      "date": "ISO 8601 date",
      "daily_count": "integer",
      "cumulative_count": "integer"
    }
  ],
  "five_year_average": {
    "daily_average": "float",
    "cumulative_average": "float",
    "years_included": "array of years"
  },
  "comparison_to_average": {
    "percentage": "float (e.g., 112.5 means 12.5% above average)",
    "status": "string (Above Average|Below Average|Average)"
  },
  "escapement_goal": {
    "minimum": "integer or null",
    "maximum": "integer or null",
    "optimal": "integer or null",
    "current_status": "string (Below Goal|Within Goal|Above Goal|Unknown)"
  },
  "peak_run_prediction": {
    "estimated_date": "ISO 8601 date or null",
    "confidence": "string (High|Medium|Low)"
  },
  "station_status": "string (Active|Inactive|Seasonal)",
  "counting_season": {
    "start_date": "ISO 8601 date",
    "end_date": "ISO 8601 date"
  }
}
```

### 🎯 Scraping Instructions
1. **Database queries** - Fish counts may be in queryable database, not simple HTML
2. **Form submissions** - May need to submit forms to get data (use Selenium/Puppeteer)
3. **Parse tables** - Data often in HTML tables with dates and counts
4. **Historical data** - Scrape past 5 years for comparison
5. **Calculate averages** - Compute 5-year daily and cumulative averages
6. **Geocode stations** - Use Google Maps API to get coordinates
7. **Chart data** - Store daily counts for generating charts in app

### 🗺️ Priority Counting Stations
- Kenai River (late-run sockeye)
- Kasilof River (sockeye)
- Russian River (early & late run)
- Copper River (Miles Lake)
- Little Susitna River (chinook & coho)
- Deshka River (chinook)
- Chulitna River (chinook)

### ⏰ Update Frequency
- **Daily at 12:00 AM Alaska Time** (during counting season May-Sept)
- **Priority:** HIGH

---

## 4. STOCKING DATA

### 📍 API Endpoint
```
GET /api/stocking
GET /api/stocking/recent (last 30 days)
GET /api/stocking/:location
GET /api/stocking/search?species=rainbow&region=R2
```

### 🔗 Source URLs

| Data Source | URL |
|-------------|-----|
| **Stocking Search Database** | https://www.adfg.alaska.gov/index.cfm?adfg=SportStockingHatcheriesSearch.main |

### 📦 Data to Extract

```json
{
  "stocking_id": "string (generate unique ID)",
  "location_name": "string (Big Lake, Nancy Lake, etc.)",
  "location_details": "string (detailed description)",
  "coordinates": {
    "latitude": "float",
    "longitude": "float"
  },
  "stocking_date": "ISO 8601 date (2026-05-15)",
  "species": {
    "common_name": "string (Rainbow Trout, Arctic Char, etc.)",
    "scientific_name": "string or null"
  },
  "quantity": {
    "number_stocked": "integer",
    "unit": "string (fish|fingerlings|fry)"
  },
  "size_info": {
    "average_size": "string (e.g., '8-10 inches')",
    "average_weight": "string or null"
  },
  "ploidy": "string (Diploid|Triploid|Unknown)",
  "strain": "string or null (genetic strain)",
  "hatchery_source": "string (Fort Richardson Hatchery, etc.)",
  "region": {
    "code": "string (R1-R5)",
    "name": "string (region name)"
  },
  "access_type": "string (Road|Hike-in|Fly-in|Boat)",
  "waterbody_type": "string (Lake|Stream|River|Pond)",
  "accessibility": {
    "road_accessible": "boolean",
    "distance_from_road": "string or null (e.g., '2 miles')",
    "boat_required": "boolean"
  },
  "stocking_history": [
    {
      "year": "integer",
      "date": "ISO 8601 date",
      "species": "string",
      "quantity": "integer",
      "size": "string"
    }
  ],
  "days_since_stocked": "integer (calculated from current date)"
}
```

### 🎯 Scraping Instructions
1. **Search form** - Submit search queries with different parameters:
   - By region (R1-R5)
   - By species (Rainbow, Char, Coho, Chinook)
   - By date range (last 30, 60, 90 days)
   - By specific location name
2. **Parse results table** - Extract all columns from results
3. **Historical queries** - Query past years for historical data
4. **Geocoding** - Use location name to get coordinates
5. **Calculate days since** - Compute days since stocking for "recently stocked" feature

### 🐟 Target Species
- Rainbow Trout
- Arctic Char
- Lake Trout
- Coho Salmon
- Chinook Salmon
- Landlocked Salmon

### ⏰ Update Frequency
- **Daily during stocking season** (April-October)
- **Weekly during off-season** (Nov-March)
- **Priority:** MEDIUM

---

## 5. REGULATIONS

### 📍 API Endpoint
```
GET /api/regulations
GET /api/regulations/:region
GET /api/regulations/area/:areaCode
GET /api/regulations/species/:speciesName
```

### 🔗 Source URLs

| Type | Region | URL |
|------|--------|-----|
| **Main** | All | https://www.adfg.alaska.gov/index.cfm?adfg=fishregulations.main |
| **Sport Fishing** | All | https://www.adfg.alaska.gov/index.cfm?adfg=fishregulations.sport |
| **Sport** | Southeast (R1) | https://www.adfg.alaska.gov/index.cfm?adfg=fishregulations.se_sportfish |
| **Sport** | Southcentral (R2) | https://www.adfg.alaska.gov/index.cfm?adfg=fishregulations.sc_sportfish |
| **Sport** | Interior (R3) | https://www.adfg.alaska.gov/index.cfm?adfg=fishregulations.int_sportfish |
| **Sport** | Southwest (R4) | https://www.adfg.alaska.gov/index.cfm?adfg=fishregulations.sw_sportfish |
| **Sport** | Arctic-YK (R5) | https://www.adfg.alaska.gov/index.cfm?adfg=fishregulations.ayk_sportfish |
| **Subsistence** | All | https://www.adfg.alaska.gov/index.cfm?adfg=fishregulations.subsistence |
| **Personal Use** | All | https://www.adfg.alaska.gov/index.cfm?adfg=fishregulations.pu |
| **Commercial** | All | https://www.adfg.alaska.gov/index.cfm?adfg=fishregulations.commercial |

### 📦 Data to Extract

```json
{
  "regulation_id": "string (unique ID)",
  "fishery_type": "string (Sport|Subsistence|Personal Use|Commercial)",
  "region": {
    "code": "string (R1-R5)",
    "name": "string (region name)"
  },
  "management_area": {
    "area_code": "string (e.g., 'Area 2', 'Kenai River')",
    "area_name": "string (full name)",
    "description": "string (detailed boundaries)",
    "coordinates": {
      "type": "Polygon",
      "coordinates": [[]]
    }
  },
  "species_regulations": [
    {
      "species": "string (Chinook Salmon, Rainbow Trout, etc.)",
      "bag_limits": {
        "resident": {
          "daily": "string (e.g., '2 fish', 'No limit')",
          "possession": "string"
        },
        "nonresident": {
          "daily": "string",
          "possession": "string"
        }
      },
      "size_restrictions": {
        "minimum_size": "string or null (e.g., '20 inches')",
        "maximum_size": "string or null",
        "slot_limit": "string or null (e.g., '20-36 inches')",
        "measurement_method": "string (total length, fork length)"
      },
      "season": {
        "open_date": "string or ISO date (June 15 or year-round)",
        "close_date": "string or ISO date",
        "status": "string (OPEN|CLOSED|YEAR_ROUND)",
        "special_seasons": "array of special season descriptions"
      },
      "special_provisions": [
        "string (catch and release only)",
        "string (bait prohibited)"
      ]
    }
  ],
  "methods_and_means": {
    "allowed_gear": ["Rod and reel", "Fly fishing", "Hand line"],
    "bait_restrictions": "string (Bait allowed|Bait prohibited|Artificial lures only)",
    "hook_restrictions": "string (Single-point barbless|Treble allowed|Unbaited only)",
    "gear_restrictions": "string (description of gear limits)"
  },
  "general_provisions": [
    "string (provisions that apply to all fishing in area)"
  ],
  "effective_date": "ISO 8601 date (2026-04-15)",
  "last_updated": "ISO 8601 datetime",
  "pdf_url": "string (URL to regulation book PDF)",
  "emergency_order_modifications": [
    "order_id (links to active emergency orders)"
  ]
}
```

### 🎯 Scraping Instructions
1. **Parse HTML pages** - Regulations in HTML tables and formatted text
2. **Download PDFs** - Download regulation book PDFs for each region
3. **Extract PDF text** - Use PyPDF2 or pdfplumber to extract text
4. **Parse tables** - Bag limits, size restrictions often in tables
5. **Management areas** - Extract area names and boundary descriptions
6. **Geocode boundaries** - Convert text descriptions to coordinates (challenging)
7. **Cross-reference** - Link regulations to emergency orders
8. **Annual update** - Full refresh every April 15 (new regulation year)

### ⏰ Update Frequency
- **Annually on April 15** (new regulations take effect)
- **Real-time via Emergency Orders** (modifications)
- **Priority:** CRITICAL

---

## 6. SPECIES INFORMATION

### 📍 API Endpoint
```
GET /api/species
GET /api/species/:speciesId
GET /api/species/search?q=salmon
```

### 🔗 Source URLs

| Data Source | URL |
|-------------|-----|
| **All Species List** | https://www.adfg.alaska.gov/index.cfm?adfg=animals.listall |
| **Species Main** | https://www.adfg.alaska.gov/index.cfm?adfg=species.main |

### 📦 Data to Extract

```json
{
  "species_id": "string (unique ID)",
  "common_names": ["Chinook Salmon", "King Salmon"],
  "scientific_name": "string (Oncorhynchus tshawytscha)",
  "family": "string (Salmonidae)",
  "description": {
    "physical": "string (detailed physical description)",
    "identification_features": [
      "Black spots on back and both lobes of tail",
      "Black gums"
    ],
    "size_range": {
      "typical_min": "string (20 inches)",
      "typical_max": "string (40 inches)",
      "record_size": "string (97 pounds)"
    },
    "coloration": "string (color patterns)",
    "distinguishing_characteristics": "string"
  },
  "images": [
    {
      "url": "string (full URL to image)",
      "caption": "string",
      "view_type": "string (side|top|underwater|juvenile)",
      "photographer": "string or null"
    }
  ],
  "similar_species": [
    {
      "species_name": "Coho Salmon",
      "species_id": "string",
      "key_differences": "Chinook has black gums; Coho has white gums"
    }
  ],
  "habitat": {
    "range": "string (geographic range in Alaska)",
    "preferred_habitat": "string (rivers, streams, ocean)",
    "depth_range": "string or null",
    "spawning_habitat": "string"
  },
  "life_history": {
    "lifespan": "string (3-7 years)",
    "spawning_behavior": "string",
    "migration_pattern": "string",
    "diet": "string"
  },
  "fishing_information": {
    "is_sport_fish": "boolean",
    "edibility": "string (Excellent|Good|Fair|Poor)",
    "typical_methods": ["Trolling", "Casting", "Drift fishing"],
    "best_season": "string (May-July)",
    "common_baits": ["Herring", "Spoons", "Plugs"]
  },
  "conservation_status": {
    "status": "string (Stable|Threatened|Endangered|Not Listed)",
    "notes": "string or null"
  },
  "regulations_note": "string (link to regulations for this species)"
}
```

### 🎯 Scraping Instructions
1. **Crawl species list** - Get list of all fish species
2. **Individual pages** - Visit each species detail page
3. **Download images** - Save all species images locally
4. **Parse descriptions** - Extract identification features
5. **Build comparison matrix** - Link similar species
6. **Species count target** - 50+ Alaska sport fish species

### 🐟 Priority Species (Top 30)
**Salmon:**
- Chinook (King) Salmon
- Coho (Silver) Salmon
- Sockeye (Red) Salmon
- Pink (Humpy) Salmon
- Chum (Dog) Salmon

**Trout & Char:**
- Rainbow Trout / Steelhead
- Cutthroat Trout
- Dolly Varden
- Arctic Char
- Lake Trout
- Brook Trout

**Other Freshwater:**
- Arctic Grayling
- Northern Pike
- Burbot
- Whitefish (multiple species)

**Marine:**
- Halibut
- Lingcod
- Rockfish (15+ species)
- Pacific Cod
- Sablefish

### ⏰ Update Frequency
- **Quarterly** (data rarely changes)
- **Priority:** MEDIUM

---

## 7. BOAT LAUNCHES

### 📍 API Endpoint
```
GET /api/boat-launches
GET /api/boat-launches/:launchId
GET /api/boat-launches/near?lat=61.5&lng=-149.5&radius=50
```

### 🔗 Source URLs

| Data Source | URL |
|-------------|-----|
| **ADFG Docks & Ramps** | https://www.adfg.alaska.gov/index.cfm?adfg=uselicense.docksramps |

### 📦 Data to Extract

```json
{
  "launch_id": "string (unique ID)",
  "name": "string (Bird Creek Boat Launch)",
  "location": {
    "address": "string or null",
    "city": "string",
    "latitude": "float",
    "longitude": "float",
    "water_body": "string (Turnagain Arm)",
    "region": "string (Southcentral)"
  },
  "launch_type": "string (Paved Ramp|Gravel Ramp|Beach Access|Dock)",
  "facilities": {
    "parking_spaces": "integer or null",
    "parking_type": "string (Paved|Gravel|Dirt)",
    "trailer_parking": "boolean",
    "restrooms": "boolean",
    "accessible": "boolean (ADA accessible)",
    "lighting": "boolean",
    "fish_cleaning_station": "boolean",
    "potable_water": "boolean"
  },
  "access": {
    "fee": "string (Free|$10|Seasonal Pass Required)",
    "hours": "string (24/7|Dawn to Dusk|Specific hours)",
    "seasonal": "boolean",
    "seasonal_dates": "string or null (May 1 - Sept 30)",
    "restrictions": "string or null"
  },
  "conditions": {
    "surface": "string (Concrete|Gravel|Dirt|Beach)",
    "lanes": "integer (number of launch lanes)",
    "suitable_for": "string (All boats|Small boats only|etc.)",
    "tide_dependent": "boolean (for saltwater launches)"
  },
  "water_type": "string (Freshwater|Saltwater|Brackish)",
  "managing_agency": "string (Alaska State Parks, Municipality, etc.)",
  "contact": {
    "phone": "string or null",
    "website": "string or null"
  },
  "images": ["array of image URLs"],
  "user_data": {
    "average_rating": "float (1-5)",
    "total_reviews": "integer",
    "last_condition_report": "ISO 8601 datetime"
  }
}
```

### 🎯 Scraping Instructions
1. **Limited ADFG data** - ADFG site has minimal boat launch info
2. **Supplement sources** - May need Alaska State Parks, municipalities
3. **Geocode locations** - Get coordinates from names/descriptions
4. **User submissions** - Plan for user-contributed data (photos, conditions)

### ⏰ Update Frequency
- **Quarterly** (static data changes slowly)
- **User data real-time** (conditions, reviews)
- **Priority:** LOW (initial), rely on user contributions

---

## 8. LICENSE INFORMATION

### 📍 API Endpoint
```
GET /api/licenses
GET /api/licenses/calculator (license requirement calculator)
```

### 🔗 Source URLs

| Data Source | URL |
|-------------|-----|
| **Main License Page** | https://www.adfg.alaska.gov/index.cfm?adfg=license.main |
| **General Fishing Licenses** | https://www.adfg.alaska.gov/index.cfm?adfg=license.general |
| **Online Store (Purchase)** | https://www.adfg.alaska.gov/Store/ |

### 📦 Data to Extract

```json
{
  "license_id": "string (unique ID)",
  "license_type": "string (Sport Fishing License, King Salmon Stamp, etc.)",
  "category": "string (Sport|Subsistence|Personal Use|Commercial)",
  "residency": "string (Resident|Non-resident|Military)",
  "duration": "string (1-day|3-day|7-day|14-day|Annual)",
  "price": {
    "amount": "float (29.00)",
    "currency": "USD"
  },
  "age_requirements": {
    "minimum_age": "integer or null (16)",
    "youth_discount_max_age": "integer or null (15)",
    "senior_discount_min_age": "integer or null (60)",
    "free_age_groups": "string (Under 16, Over 60 residents)"
  },
  "coverage": {
    "description": "string (what this license allows)",
    "geographic_coverage": "string (All Alaska waters)",
    "species_covered": ["All sport fish except king salmon"],
    "limitations": ["King Salmon Stamp required for kings"]
  },
  "requirements": [
    "Alaska residency (if resident license)",
    "Proof of age for youth/senior"
  ],
  "harvest_record_required": "boolean",
  "harvest_record_species": ["King Salmon", "Lingcod", "Rockfish"],
  "purchase_info": {
    "online_url": "string (direct purchase link)",
    "in_person_vendors": "string (description)",
    "instant_issuance": "boolean"
  },
  "valid_period": {
    "calendar_year": "boolean (Jan 1 - Dec 31)",
    "from_purchase": "boolean (duration from purchase date)",
    "specific_dates": "string or null"
  },
  "exemptions": [
    "Alaska residents under 16",
    "Alaska residents 60 and older",
    "Active duty military on leave"
  ],
  "additional_stamps": [
    {
      "stamp_name": "King Salmon Stamp",
      "required_for": "King salmon fishing",
      "price": 15.00
    }
  ]
}
```

### 🎯 Scraping Instructions
1. **Parse HTML tables** - License types and prices in tables
2. **Extract requirements** - Parse text for age, residency requirements
3. **Purchase links** - Direct links to online store

### ⏰ Update Frequency
- **Annually** (prices typically change once per year)
- **Priority:** MEDIUM

---

## 9. THIRD-PARTY DATA SOURCES

### 🌦️ Weather Data - NOAA

**Provider:** NOAA National Weather Service  
**API Documentation:** https://www.weather.gov/documentation/services-web-api

**Endpoints Needed:**
```
GET https://api.weather.gov/points/{latitude},{longitude}
GET https://api.weather.gov/gridpoints/{office}/{gridX},{gridY}/forecast
GET https://api.weather.gov/alerts/active?area=AK
```

**Data Points:**
- Current temperature, conditions
- Hourly forecast (48 hours)
- 7-day forecast
- Wind speed/direction
- Precipitation probability
- Weather alerts

---

### 🌊 Tide Data - NOAA

**Provider:** NOAA Tides & Currents  
**API Documentation:** https://tidesandcurrents.noaa.gov/api/

**Endpoints:**
```
GET https://tidesandcurrents.noaa.gov/api/datagetter
  ?product=predictions
  &application=YourApp
  &begin_date=20260209
  &end_date=20260210
  &datum=MLLW
  &station=9455920
  &time_zone=lst_ldt
  &units=english
  &interval=hilo
  &format=json
```

**Data Points:**
- High/low tide predictions
- Tide times
- Tide heights
- Current information

**Major Alaska Tide Stations:**
- Anchorage: 9455920
- Juneau: 9452210
- Ketchikan: 9450460
- Sitka: 9451600
- Seward: 9455090

---

### 🌐 Mapping - Google Maps

**Provider:** Google Maps Platform  
**APIs Needed:**
- Maps JavaScript API
- Geocoding API
- Directions API
- Places API

**Use Cases:**
- Display interactive maps
- Geocode location names to coordinates
- Get driving directions to boat launches
- Search for nearby locations

---

## 10. SCRAPING SCHEDULE

### ⏰ Update Priorities

| Priority | Frequency | Data Source |
|----------|-----------|-------------|
| **CRITICAL** | **Every 30 minutes** | Emergency Orders (all regions) |
| **HIGH** | **Every 6 hours** | Fishing Reports (peak season) |
| **HIGH** | **Daily at 12 AM AK** | Fish Counts |
| **MEDIUM** | **Daily** | Stocking Data (during season), Fishing Reports (off-season) |
| **MEDIUM** | **Weekly** | User-submitted boat launch conditions |
| **LOW** | **Quarterly** | Species data, Boat launch static data |
| **ANNUAL** | **April 15** | Regulations, License information |

---

## 🛠️ TECHNICAL IMPLEMENTATION GUIDE

### Scraping Tools Recommendations

**Python Stack:**
```python
# Web scraping
import requests
from bs4 import BeautifulSoup
import selenium
from selenium import webdriver

# PDF parsing
import PyPDF2
import pdfplumber

# Data processing
import pandas as pd
import json

# Database
import psycopg2  # PostgreSQL
import redis  # Caching

# Scheduling
from apscheduler.schedulers.background import BackgroundScheduler

# Geocoding
from geopy.geocoders import GoogleV3
```

**Node.js Stack:**
```javascript
// Web scraping
const axios = require('axios');
const cheerio = require('cheerio');
const puppeteer = require('puppeteer');

// PDF parsing
const pdfParse = require('pdf-parse');

// Database
const { Pool } = require('pg'); // PostgreSQL
const redis = require('redis');

// Scheduling
const cron = require('node-cron');
```

---

### Scraping Best Practices

1. **Respect robots.txt**
   - Check ADFG robots.txt: https://www.adfg.alaska.gov/robots.txt
   - Respect crawl delays

2. **User Agent**
   ```
   User-Agent: AlaskaFishingApp/1.0 (https://yourapp.com; contact@yourapp.com)
   ```

3. **Rate Limiting**
   - Emergency Orders: Every 30 min (48 requests/day)
   - Fishing Reports: Every 6 hours (4 requests/day)
   - Respect 1-2 second delay between requests

4. **Error Handling**
   - Log all scraping errors
   - Retry failed requests (exponential backoff)
   - Fallback to cached data on failure
   - Alert on 3+ consecutive failures

5. **Data Validation**
   - Validate scraped data structure
   - Check for missing required fields
   - Timestamp all data with "last_updated"

6. **Change Detection**
   - Store hash of scraped content
   - Compare with previous scrape
   - Trigger notifications only on changes

---

### Database Schema Recommendations

**Tables:**
- `fishing_reports`
- `emergency_orders`
- `fish_counts`
- `fish_count_history`
- `stocking_events`
- `stocking_history`
- `regulations`
- `species`
- `boat_launches`
- `licenses`
- `scraping_logs`

**Indexes:**
- `fishing_reports(region, publication_date)`
- `emergency_orders(region, status, effective_date)`
- `fish_counts(station_id, date)`
- `stocking_events(location_name, stocking_date)`

---

### API Response Format

```json
{
  "success": true,
  "data": {},
  "metadata": {
    "last_updated": "2026-02-09T19:57:00Z",
    "source": "ADFG",
    "cache_hit": false,
    "data_age_minutes": 15
  },
  "errors": null
}
```

---

## 📞 CONTACT ADFG

Consider reaching out to ADFG for:
- Official data partnership
- API access (if available)
- Permission for data usage
- Feedback on your app

**Contact:**
- Website: https://www.adfg.alaska.gov/index.cfm?adfg=contact.main
- Phone: (907) 465-4100

---

## ✅ NEXT STEPS

1. ✅ Review all URLs and data structures
2. ⚙️ Set up development environment
3. 🕷️ Build scrapers for each data source
4. 🗄️ Design database schema
5. 🔧 Create REST API endpoints
6. ⏰ Set up scheduling system
7. 📱 Integrate with mobile app
8. 🧪 Test with real ADFG data
9. 🚀 Deploy and monitor

---

**Document Version:** 1.0  
**Last Updated:** February 9, 2026  
**Total URLs:** 30+  
**API Endpoints:** 8 major endpoints
