# Plasso Plastics – iOS Technical Documentation

## 1. Project Overview

Plasso Plastics is a **dual-role marketplace app for trading scrap plastics**, connecting two kinds of users within a single binary:

- **Seller** – lists/sells scrap plastic material, tracks orders, chats with buyers.
- **Buyer** – browses/requests scrap material, tracks order status, chats with sellers.

The app is built with **UIKit** (one SwiftUI file present for API enum helper) targeting iOS, using a **lightweight MVVM** architecture with a custom REST networking layer built on top of Alamofire, and Firebase for push notifications, analytics, and crash reporting.

- Base API: `https://plassobe.com/` (dev: `http://15.207.35.97/plasso-plastic/`)
- Minimum deployment target: iOS 15.0 (Podfile `post_install` enforces this floor)
- Dependency manager: **CocoaPods**

---

## 2. Architecture

1. **View Controllers** — split into two parallel module trees:
   - `SellerVC/` — Seller-facing screens (Login/OTP, Signup, Business Details, Home, Status, History, Order Detail, Chat, Profile, Tab Bar, etc.)
   - `BuyerVC/` — Buyer-facing screens (mirrors Seller structure: Login/OTP, Home, Status, History, Request Detail, Chat, Profile, Map, Filter, etc.)
2. **ViewModel/** — Business/networking logic per feature, decoupled from view controllers:
   - `AuthenticationViewModel` — login, OTP verification, signup, FAQ, CMS, app version check
   - `HomeViewModel`, `ItemDetailViewModel`, `ProfileViewModel`, `ChatViewModel`, `Request View Model`
3. **Network Manager/**
   - `Api.swift` — single `enum Api` listing every REST endpoint path (login, signup, seller/buyer home, status, history, chat, ratings, contact us, device token, app version, etc.)
   - `NetworkManager.swift` — generic Alamofire wrapper (`NetworkResult<T>`, `Status<T>` response envelope, JSON + multipart requests, loading indicator integration)
   - `LocationManager.swift` — CoreLocation + GoogleMaps/Places wrapper for address/geolocation
   - `Network Rechability.swift` — network reachability check
4. **TableViewCell/ & CollectionViewCell/** — reusable cells for chat bubbles, order/status lists, notifications, item details, ratings, image uploads, carousels, etc.
5. **Utilies/** (sic) — cross-cutting helpers: `MyUserDefaults` (typed UserDefaults wrapper), `Extensions`, `ImagePicker`/`GalleryPermission`, `Indicator` (loading HUD), `ShowAlert`, `SnackBar`, `Stringloc` (localization helper).
6. **Delegates/** — `AppDelegate` (Firebase/Google Maps/Push setup, IQKeyboardManager config) and `SceneDelegate`.

### Core Flows Implemented
- Mobile-number based login & OTP verification
- Role selection (Buyer vs Seller) onboarding
- Seller signup with business details (company name, PAN, GST, geolocation, address, pincode)
- Home feed / item listing with categories, search & filters
- Item detail with image gallery, quantity/units, scrap type selection
- Order/request lifecycle: post request → status tracking → history → order/request details → ratings & reviews
- In-app chat (list + 1:1 conversation with text/image attachments)
- Push notifications (FCM) with foreground/background handling and device-token registration
- Profile view/edit (with image upload)
- Maps-based address/location picking (Google Maps & Places autocomplete)
- Static content: About Us, Contact Us, FAQ, CMS pages, Call/help support
- App version / force-update check

---

## 3. Third-Party Dependencies (CocoaPods)

| # | Pod | Version | Purpose |
|---|-----|---------|---------|
| 1 | **Alamofire** | 4.9.1 | HTTP networking layer underlying `NetworkManager` (JSON & multipart requests) |
| 2 | **Kingfisher** | 8.13.0 | Async image loading & caching (remote item/profile images) |
| 3 | **IQKeyboardManagerSwift** | 6.5.16 | Automatic keyboard avoidance/toolbar across all text fields |
| 4 | **BSImagePicker** | 3.3.3 | In-app multi-photo picker (gallery selection for uploads) |
| 5 | **KRProgressHUD** | 3.4.8 | Loading/progress HUD shown during network calls |
| 6 | **DropDown** | 2.3.10 | Dropdown/picker menus (e.g., scrap type, filters) |
| 7 | **GoogleMaps** | 10.15.0 | Map rendering for address/location selection |
| 8 | **GooglePlaces** | 10.15.0 | Place/address autocomplete search |
| 9 | **UPCarouselFlowLayout** | 1.1.2 | Carousel-style `UICollectionView` layout (home banners/onboarding) |
| 10 | **JXPageControl** | 0.1.5 | Custom page indicator for carousels/onboarding |
| 11 | **SOTabBar** | 1.1.3 | Custom-styled tab bar controller |
| 12 | **Cosmos** | 23.0.0 | Star-rating UI control (seller/buyer ratings & reviews) |
| 13 | **IBAnimatable** | 6.1.0 | Interface-Builder-driven animations & styled view design |
| 14 | **NVActivityIndicatorView/Extended** | (bundled) | Animated loading indicators |
| 15 | **DBAttachmentPickerController** | 1.1.4 | Document/file attachment picker (chat & upload flows) |
| 16 | **SKPhotoBrowser** | 7.1.0 | Full-screen photo viewer/gallery (item images, chat attachments) |
| 17 | **Firebase/Core** | 12.19.0 | Firebase SDK bootstrap (`FirebaseApp.configure()`) |
| 18 | **Firebase/Analytics** | 12.19.0 | Usage analytics |
| 19 | **Firebase/Messaging** | 12.19.0 | Push notifications (FCM token, APNs bridging) |
| 20 | **Firebase/Crashlytics** | 12.19.0 | Crash reporting |

### Transitive / supporting libraries (pulled in automatically)
`GoogleUtilities`, `GoogleAppMeasurement`, `GoogleDataTransport`, `GoogleAdsOnDeviceConversion`, `FirebaseCore(Extension/Internal)`, `FirebaseInstallations`, `FirebaseRemoteConfigInterop`, `FirebaseSessions`, `nanopb`, `PromisesObjC`, `PromisesSwift`, `KRActivityIndicatorView` (dependency of KRProgressHUD).

### First-party API keys configured in `AppDelegate`
- `GMSPlacesClient` / `GMSServices` API key (Google Maps & Places)
- Firebase config via `GoogleService-Info.plist`

---

## 4. Backend Integration Summary

All endpoints are centralized in `Network Manager/Api.swift` as a single `enum Api`, grouped by role:

- **Shared**: `login`, `mobileVerify`, `SignUp`, `TypeOfScrap`, `ScrapForm`, `QuantityUnit`, `Call`, `AppVersion`
- **Seller-prefixed** (`api/seller/...`): profile, edit-profile, notification, home, view-all-item, product/status, status-details, rating-review, item-details, custom-product, chat list/details/send-message, cms, faq, contact-us, device-token
- **Buyer-prefixed** (`api/user/...`): notification, order-status, order-details, get-profile, edit-profile, order-history, view-all-product, product-details, chat list/details/send-message, contact-us, rating-review, custom-add-request

Responses are decoded through a generic `Status<T>` envelope (`status`, `message`, `data`, `total`) and surfaced via `NetworkResult<T>` (`.success(data, code)` / `.failure(message)`).

---

## 5. Notes / Observations
- Project naming retains legacy identifiers from a prior codebase template (`ADChat`, class headers reference "Udit"/"Aquib"), suggesting the networking/chat layer was adapted from an existing starter project rather than built from scratch.
- `Pods/` directory is checked into source control (vendored dependencies) rather than relying solely on `Podfile.lock` + `pod install`.
