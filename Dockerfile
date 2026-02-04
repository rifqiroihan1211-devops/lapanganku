# Gunakan PHP 8.2 FPM (Stabil untuk CI4)
FROM php:8.2-fpm

# Install dependencies sistem dan ekstensi PHP yang dibutuhkan CI4
RUN apt-get update && apt-get install -y \
    git \
    curl \
    libpng-dev \
    libonig-dev \
    libxml2-dev \
    zip \
    unzip \
    libicu-dev \
    libzip-dev \
    && docker-php-ext-install pdo_mysql mbstring exif pcntl bcmath gd intl zip mysqli

# Install Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Set working directory
WORKDIR /var/www/html

# Clean up
RUN apt-get clean && rm -rf /var/lib/apt/lists/*
