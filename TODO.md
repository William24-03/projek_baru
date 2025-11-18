# TODO List for E-Commerce Telur App

## Step 1: Create Model Classes
- [x] Create `lib/models/user.dart` for User model with role (admin/user)
- [x] Create `lib/models/product.dart` for Product model (telur with attributes like name, price, stock, etc.)
- [x] Create `lib/models/order.dart` for Order model with items, status, etc.
- [x] Update User model to use 'phone' instead of 'phoneNumber'
- [x] Update Product model to include 'category' and 'unit' fields
- [x] Update Order model to include 'deliveryMethod', 'paymentMethod', and 'address' fields

## Step 2: Create Service Classes
- [x] Create `lib/services/auth_service.dart` for authentication (login, register, forgot password)
- [x] Create `lib/services/product_service.dart` for CRUD operations on products
- [x] Create `lib/services/order_service.dart` for order management
- [x] Integrate with backend (e.g., Firebase or mock API for now)
- [x] Update services to use new model fields (phone, category, unit, deliveryMethod, etc.)

## Step 3: Update Authentication Pages
- [x] Update `lib/pages/register_page.dart` to include form for registration with role selection (admin/user) and phone number
- [x] Create `lib/pages/admin_register_page.dart` for admin-only registration
- [x] Update `lib/pages/forgot_password_page.dart` to include form for password reset
- [x] Update `lib/pages/login_page.dart` to handle role-based navigation after login and add admin register link

## Step 4: Create Role-Based Home Pages
- [x] Create `lib/pages/admin_home_page.dart` for admin dashboard (manage products)
- [x] Create `lib/pages/user_home_page.dart` for user home (browse products)

## Step 5: Implement CRUD for Products (Admin)
- [x] Create `lib/pages/add_product_page.dart` for adding new products
- [x] Create `lib/pages/edit_product_page.dart` for editing products
- [x] Add delete functionality in admin home

## Step 6: Implement Order Management
- [x] Create `lib/pages/admin_orders_page.dart` for admin to manage orders (view, update status)
- [x] Create `lib/pages/user_orders_page.dart` for users to view their order history
- [x] Add order management buttons to admin home page

## Step 7: Implement User Profile and Navigation
- [x] Create `lib/pages/user_profile_page.dart` for user profile management
- [x] Add navigation buttons to user home page (orders, profile)
- [x] Update main.dart with new routes for orders and profile pages

## Step 8: Implement User Features
- [ ] Create `lib/pages/product_list_page.dart` for browsing products
- [ ] Create `lib/pages/product_detail_page.dart` for product details
- [ ] Create `lib/pages/cart_page.dart` for shopping cart
- [ ] Create `lib/pages/checkout_page.dart` for checkout process

## Step 9: State Management Integration
- [ ] Set up Provider for state management (user session, cart, products)
- [ ] Update main.dart to use Provider and handle initial routing based on login status

## Step 10: UI Enhancements and Testing
- [ ] Add navigation drawer or bottom nav for role-based menus
- [ ] Test all CRUD operations
- [ ] Test authentication flow
- [ ] Test order management flow
- [ ] Polish UI with assets (egg icons, etc.)

## Step 11: Backend Integration (Optional)
- [ ] If using real backend, update services to connect to API
- [ ] Add error handling for network requests

## Step 12: New Admin Features
- [x] Implement Dashboard Analytics (sales reports, charts, stock alerts)
- [x] Implement User Management (view users, manage accounts)
