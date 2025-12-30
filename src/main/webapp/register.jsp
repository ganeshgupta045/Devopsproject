<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Register - EventSys</title>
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
                <h1 class="text-3xl font-bold text-gray-900">Create Account</h1>
                <p class="text-gray-500 mt-2">Join us to explore events</p>
            </div>

            <% if (request.getAttribute("error") !=null) { %>
                <div class="bg-red-50 border-l-4 border-red-500 text-red-700 p-4 mb-6 rounded-r" role="alert">
                    <p class="font-medium">Error</p>
                    <p>
                        <%= request.getAttribute("error") %>
                    </p>
                </div>
                <% } %>

                    <form action="${pageContext.request.contextPath}/auth/register" method="post" class="space-y-5">
                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-1">Username</label>
                            <input type="text" name="username" required
                                class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-brand-600 focus:border-brand-600 transition outline-none">
                        </div>

                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-1">Password</label>
                            <input type="password" name="password" required
                                class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-brand-600 focus:border-brand-600 transition outline-none">
                        </div>

                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-1">I want to be a</label>
                            <div class="relative">
                                <select name="role"
                                    class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-brand-600 focus:border-brand-600 transition outline-none appearance-none bg-white">
                                    <option value="USER">User (I want to join events)</option>
                                    <option value="ADMIN">Admin (I want to organize events)</option>
                                </select>
                                <div class="absolute inset-y-0 right-0 flex items-center px-4 pointer-events-none">
                                    <svg class="w-4 h-4 text-gray-500" fill="none" stroke="currentColor"
                                        viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                            d="M19 9l-7 7-7-7"></path>
                                    </svg>
                                </div>
                            </div>
                        </div>

                        <button type="submit"
                            class="w-full bg-brand-600 hover:bg-brand-700 text-white font-bold py-3 rounded-lg transition duration-200 transform hover:scale-[1.02] shadow-lg">
                            Create Account
                        </button>
                    </form>

                    <div class="mt-8 text-center text-sm">
                        <p class="text-gray-600">
                            Already have an account?
                            <a href="${pageContext.request.contextPath}/auth/login"
                                class="text-brand-600 hover:text-brand-700 font-semibold">Login</a>
                        </p>
                    </div>
        </div>
    </body>

    </html>