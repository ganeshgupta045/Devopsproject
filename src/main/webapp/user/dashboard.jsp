<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="jakarta.tags.core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>User Dashboard - EventSys</title>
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

        <body class="bg-gray-50 flex h-screen overflow-hidden">

            <!-- Sidebar -->
            <aside class="hidden w-64 bg-white border-r border-gray-200 md:flex flex-col">
                <div class="h-16 flex items-center justify-center border-b border-gray-200">
                    <span class="text-2xl font-bold text-brand-600">EventSys</span>
                </div>
                <nav class="flex-1 overflow-y-auto py-4">
                    <ul class="space-y-1 px-2">
                        <li>
                            <a href="${pageContext.request.contextPath}/user/dashboard"
                                class="flex items-center px-4 py-3 text-brand-600 bg-indigo-50 rounded-lg group">
                                <svg class="w-5 h-5 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                        d="M4 6h16M4 10h16M4 14h16M4 18h16"></path>
                                </svg>
                                <span class="font-medium">Browse Events</span>
                            </a>
                        </li>
                        <li>
                            <a href="${pageContext.request.contextPath}/user/myevents"
                                class="flex items-center px-4 py-3 text-gray-600 hover:bg-gray-50 hover:text-gray-900 rounded-lg group transition">
                                <svg class="w-5 h-5 mr-3 text-gray-400 group-hover:text-gray-500" fill="none"
                                    stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                        d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-3 7h3m-3 4h3m-6-4h.01M9 16h.01">
                                    </path>
                                </svg>
                                <span class="font-medium">My Registrations</span>
                            </a>
                        </li>
                    </ul>
                </nav>
                <div class="p-4 border-t border-gray-200">
                    <a href="${pageContext.request.contextPath}/auth/logout"
                        class="flex items-center w-full px-4 py-2 text-red-600 hover:bg-red-50 rounded-lg transition">
                        <svg class="w-5 h-5 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h4a3 3 0 013 3v1">
                            </path>
                        </svg>
                        <span class="font-medium">Logout</span>
                    </a>
                </div>
            </aside>

            <!-- Main Content -->
            <div class="flex-1 flex flex-col overflow-hidden">
                <!-- Top Header for Mobile -->
                <header class="md:hidden flex items-center justify-between h-16 bg-white border-b border-gray-200 px-4">
                    <span class="text-xl font-bold text-brand-600">EventSys</span>
                    <a href="${pageContext.request.contextPath}/auth/logout" class="text-gray-500">Logout</a>
                </header>

                <main class="flex-1 overflow-x-hidden overflow-y-auto bg-gray-50 p-6 md:p-8">
                    <div class="mb-8">
                        <h1 class="text-3xl font-bold text-gray-900">Available Events</h1>
                        <p class="text-gray-500 mt-1">Discover and join events happening around you.</p>
                    </div>

                    <% if (request.getParameter("registered") !=null) { %>
                        <div
                            class="mb-6 bg-green-50 border border-green-200 text-green-800 p-4 rounded-lg flex items-center">
                            <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                    d="M5 13l4 4L19 7"></path>
                            </svg>
                            <span>You have successfully registered for the event!</span>
                        </div>
                        <% } %>

                            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                                <c:forEach var="event" items="${allEvents}">
                                    <div
                                        class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden hover:shadow-lg transition duration-300 flex flex-col h-full">
                                        <div class="p-6 flex-grow">
                                            <h3 class="text-xl font-bold text-gray-900 mb-2">${event.name}</h3>
                                            <div class="flex items-center text-sm text-gray-500 mb-4 space-x-4">
                                                <span class="flex items-center">
                                                    <svg class="w-4 h-4 mr-1 text-brand-600" fill="none"
                                                        stroke="currentColor" viewBox="0 0 24 24">
                                                        <path stroke-linecap="round" stroke-linejoin="round"
                                                            stroke-width="2"
                                                            d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z">
                                                        </path>
                                                    </svg>
                                                    ${event.date}
                                                </span>
                                                <span class="flex items-center">
                                                    <svg class="w-4 h-4 mr-1 text-brand-600" fill="none"
                                                        stroke="currentColor" viewBox="0 0 24 24">
                                                        <path stroke-linecap="round" stroke-linejoin="round"
                                                            stroke-width="2"
                                                            d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z">
                                                        </path>
                                                        <path stroke-linecap="round" stroke-linejoin="round"
                                                            stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z">
                                                        </path>
                                                    </svg>
                                                    ${event.location}
                                                </span>
                                            </div>
                                            <p class="text-gray-600 mb-6 leading-relaxed">${event.description}</p>
                                        </div>
                                        <div class="p-6 bg-gray-50 border-t border-gray-100 mt-auto">
                                            <c:choose>
                                                <c:when test="${registeredEventIds.contains(event.id)}">
                                                    <button disabled
                                                        class="w-full bg-green-100 text-green-800 font-semibold py-2.5 rounded-lg flex items-center justify-center cursor-default">
                                                        <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor"
                                                            viewBox="0 0 24 24">
                                                            <path stroke-linecap="round" stroke-linejoin="round"
                                                                stroke-width="2" d="M5 13l4 4L19 7"></path>
                                                        </svg>
                                                        Registered
                                                    </button>
                                                </c:when>
                                                <c:otherwise>
                                                    <form action="${pageContext.request.contextPath}/user/register"
                                                        method="post">
                                                        <input type="hidden" name="eventId" value="${event.id}">
                                                        <button type="submit"
                                                            class="w-full bg-brand-600 hover:bg-brand-700 text-white font-semibold py-2.5 rounded-lg transition transform hover:translate-y-px shadow-sm">
                                                            Register Now
                                                        </button>
                                                    </form>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>
                                </c:forEach>

                                <c:if test="${empty allEvents}">
                                    <div class="col-span-full text-center py-12">
                                        <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor"
                                            viewBox="0 0 24 24">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                                d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z">
                                            </path>
                                        </svg>
                                        <h3 class="mt-2 text-sm font-medium text-gray-900">No events</h3>
                                        <p class="mt-1 text-sm text-gray-500">There are no upcoming events at the
                                            moment.</p>
                                    </div>
                                </c:if>
                            </div>
                </main>
            </div>
        </body>

        </html>