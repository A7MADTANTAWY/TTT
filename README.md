# shopery

## App Structure

src/
 ├── assets/              # Images, fonts, icons, static files
 │
 ├── components/          # Atomic Design (same as web)
 │    ├── atoms/
 │    ├── molecules/
 │    ├── organisms/
 │    ├── templates/
 │    └── screens/        # Screens equivalent to pages
 │
 ├── features/            # Feature-based modules
 │    ├── auth/           # Authentication
 │    ├── chat/           # Messaging
 │    ├── profile/        # User profile
 │    └── shop/           # E-commerce example
 │
 ├── navigation/          # React Navigation / Flutter Navigator
 ├── hooks/               # Custom hooks
 ├── services/            # API clients
 ├── utils/               # Global utilities
 ├── styles/              # Global styling (Theme, Colors)
 ├── config/              # Environment variables, constants
 ├── App.tsx              # Root app
 └── main.tsx             # Entry point
