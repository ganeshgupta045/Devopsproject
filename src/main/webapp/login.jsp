<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Login - EventSys</title>
        <script src="https://cdn.tailwindcss.com"></script>
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <script>
            tailwind.config = {
                theme: {
                    extend: {
                        fontFamily: { sans: ['Inter', 'sans-serif'] },
                        colors: { brand: { 600: '#4f46e5', 700: '#4338ca' } }
                    }
                }
            }
        </script>
    </head>

    <body class="bg-gray-100 flex items-center justify-center min-h-screen">

        <div class="w-full max-w-md bg-white rounded-2xl shadow-xl overflow-hidden p-8 sm:p-10">
            <div class="text-center mb-10">
                <h1 class="text-3xl font-bold text-gray-900">Welcome Back</h1>
                <p class="text-gray-500 mt-2">Sign in to access your dashboard</p>
            </div>

            <% if (request.getAttribute("error") !=null) { %>
                <div class="bg-red-50 border-l-4 border-red-500 text-red-700 p-4 mb-6 rounded-r" role="alert">
                    <p class="font-medium">Error</p>
                    <p>
                        <%= request.getAttribute("error") %>
                    </p>
                </div>
                <% } %>
                    <% if (request.getParameter("registered") !=null) { %>
                        <div class="bg-green-50 border-l-4 border-green-500 text-green-700 p-4 mb-6 rounded-r"
                            role="alert">
                            <p class="font-medium">Success</p>
                            <p>Registration successful! Please login.</p>
                        </div>
                        <% } %>

                            <form action="${pageContext.request.contextPath}/auth/login" method="post"
                                class="space-y-6">
                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-1">Username</label>
                                    <div class="relative">
                                        <div
                                            class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none text-gray-400">
                                            <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                                    d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z">
                                                </path>
                                            </svg>
                                        </div>
                                        <input type="text" name="username" required
                                            class="w-full pl-10 pr-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-brand-600 focus:border-brand-600 transition outline-none"
                                            placeholder="Enter your username">
                                    </div>
                                </div>

                                <div>
                                    <label class="block text-sm font-medium text-gray-700 mb-1">Password</label>
                                    <div class="relative">
                                        <div
                                            class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none text-gray-400">
                                            <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                                    d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z">
                                                </path>
                                            </svg>
                                        </div>
                                        <input type="password" name="password" required
                                            class="w-full pl-10 pr-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-brand-600 focus:border-brand-600 transition outline-none"
                                            placeholder="Enter your password">
                                    </div>
                                </div>

                                <button type="submit"
                                    class="w-full bg-brand-600 hover:bg-brand-700 text-white font-bold py-3 rounded-lg transition duration-200 transform hover:scale-[1.02] shadow-lg">
                                    Sign In
                                </button>
                            </form>

                            <div class="mt-8 text-center">
                                <p class="text-gray-600 text-sm">
                                    Don't have an account?
                                    <a href="${pageContext.request.contextPath}/auth/register"
                                        class="text-brand-600 hover:text-brand-700 font-semibold">Register</a>
                                </p>
                                <p class="mt-4">
                                    <a href="${pageContext.request.contextPath}/"
                                        class="text-gray-500 hover:text-gray-700 text-sm">Back to Home</a>
                                </p>
                            </div>
        </div>
    </body>

    </html>