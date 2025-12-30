<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Event Management System</title>
        <script src="https://cdn.tailwindcss.com"></script>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <script>
            tailwind.config = {
                theme: {
                    extend: {
                        fontFamily: {
                            sans: ['Inter', 'sans-serif'],
                        },
                        colors: {
                            brand: {
                                50: '#eef2ff',
                                100: '#e0e7ff',
                                500: '#6366f1', // Indigo 500
                                600: '#4f46e5', // Indigo 600
                                700: '#4338ca', // Indigo 700
                            }
                        }
                    }
                }
            }
        </script>
        <style>
            body {
                font-family: 'Inter', sans-serif;
            }
        </style>
    </head>

    <body class="bg-gray-50 text-gray-900">

        <!-- Navigation -->
        <nav class="bg-white shadow-sm fixed w-full z-10 top-0">
            <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
                <div class="flex justify-between h-16">
                    <!-- Logo -->
                    <div class="flex-shrink-0 flex items-center">
                        <span class="text-2xl font-bold text-brand-600 tracking-tight">EventSys</span>
                    </div>
                    <!-- Desktop Menu -->
                    <div class="hidden md:flex items-center space-x-8">
                        <a href="${pageContext.request.contextPath}/"
                            class="text-gray-600 hover:text-brand-600 font-medium transition">Home</a>
                        <a href="${pageContext.request.contextPath}/auth/login"
                            class="text-gray-600 hover:text-brand-600 font-medium transition">Login</a>
                        <a href="${pageContext.request.contextPath}/auth/register"
                            class="bg-brand-600 hover:bg-brand-700 text-white px-5 py-2.5 rounded-full font-medium transition shadow-lg shadow-brand-500/30">Register</a>
                    </div>
                    <!-- Mobile Menu Button (Simple implementation) -->
                    <div class="md:hidden flex items-center">
                        <a href="${pageContext.request.contextPath}/auth/login"
                            class="text-gray-600 hover:text-brand-600 font-medium mr-4">Login</a>
                    </div>
                </div>
            </div>
        </nav>

        <!-- Hero Section -->
        <div class="pt-24 pb-12 md:pt-32 md:pb-24 bg-gradient-to-br from-white to-brand-50">
            <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
                <h1 class="text-4xl md:text-6xl font-extrabold text-gray-900 tracking-tight mb-6">
                    Manage Your Events <span
                        class="text-transparent bg-clip-text bg-gradient-to-r from-brand-600 to-purple-600">Smartly</span>
                </h1>
                <p class="mt-4 text-xl text-gray-600 max-w-2xl mx-auto mb-10">
                    The all-in-one platform to create, manage, and discover events effortlessly. Join our community
                    today.
                </p>
                <div class="flex flex-col sm:flex-row justify-center gap-4">
                    <a href="${pageContext.request.contextPath}/auth/register"
                        class="px-8 py-4 bg-brand-600 hover:bg-brand-700 text-white text-lg font-semibold rounded-xl shadow-xl shadow-brand-500/20 transition transform hover:-translate-y-1">
                        Create Event
                    </a>
                    <a href="${pageContext.request.contextPath}/auth/login"
                        class="px-8 py-4 bg-white hover:bg-gray-50 text-gray-700 text-lg font-semibold rounded-xl border border-gray-200 shadow-sm transition">
                        View Events
                    </a>
                </div>
            </div>
        </div>

        <!-- Features Section -->
        <div class="py-20 bg-white">
            <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
                <div class="text-center mb-16">
                    <h2 class="text-3xl font-bold text-gray-900">Why Choose EventSys?</h2>
                    <p class="mt-4 text-lg text-gray-500">Everything you need to host successful events.</p>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-3 gap-10">
                    <!-- Feature 1 -->
                    <div
                        class="p-8 bg-gray-50 rounded-2xl border border-gray-100 hover:shadow-lg transition duration-300">
                        <div
                            class="w-12 h-12 bg-blue-100 rounded-lg flex items-center justify-center mb-6 text-blue-600">
                            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                    d="M13 10V3L4 14h7v7l9-11h-7z"></path>
                            </svg>
                        </div>
                        <h3 class="text-xl font-bold text-gray-900 mb-3">Fast & Efficient</h3>
                        <p class="text-gray-600">Built with performance in mind. Experience lightning-fast load times
                            and smooth interactions.</p>
                    </div>

                    <!-- Feature 2 -->
                    <div
                        class="p-8 bg-gray-50 rounded-2xl border border-gray-100 hover:shadow-lg transition duration-300">
                        <div
                            class="w-12 h-12 bg-purple-100 rounded-lg flex items-center justify-center mb-6 text-purple-600">
                            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                    d="M12 6V4m0 2a2 2 0 100 4m0-4a2 2 0 110 4m-6 8a2 2 0 100-4m0 4a2 2 0 110-4m0 4v2m0-6V4m6 6v10m6-2a2 2 0 100-4m0 4a2 2 0 110-4m0 4v2m0-6V4">
                                </path>
                            </svg>
                        </div>
                        <h3 class="text-xl font-bold text-gray-900 mb-3">Easy Management</h3>
                        <p class="text-gray-600">Intuitive dashboard for admins and users. Manage attendees and details
                            with ease.</p>
                    </div>

                    <!-- Feature 3 -->
                    <div
                        class="p-8 bg-gray-50 rounded-2xl border border-gray-100 hover:shadow-lg transition duration-300">
                        <div
                            class="w-12 h-12 bg-green-100 rounded-lg flex items-center justify-center mb-6 text-green-600">
                            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                    d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z">
                                </path>
                            </svg>
                        </div>
                        <h3 class="text-xl font-bold text-gray-900 mb-3">Community Focused</h3>
                        <p class="text-gray-600">Connect with like-minded individuals and grow your local or global
                            community.</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Footer -->
        <footer class="bg-gray-900 text-white py-12">
            <div class="max-w-7xl mx-auto px-4 text-center">
                <p class="text-gray-400">&copy; 2025 Event Management System. All rights reserved.</p>
            </div>
        </footer>

    </body>

    </html>