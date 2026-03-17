<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="Dwad.Dashboard" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <div class="container-fluid py-4">
        <div class="row mb-4">
            <div class="col">
                <h1 class="h2">Business Dashboard</h1>
                <p class="text-muted">Real-time insights from Kumari Cinemas data.</p>
            </div>
        </div>

        <!-- Metric Cards -->
        <div class="row g-4 mb-4">
            <div class="col-md-4">
                <div class="card shadow-sm border-0 bg-success text-white h-100">
                    <div class="card-body">
                        <h6 class="card-title text-uppercase opacity-75">Tickets Sold</h6>
                        <h2 class="display-6 fw-bold" id="totalTicketsText">0</h2>
                        <p class="mb-0 small">Active bookings</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card shadow-sm border-0 bg-info text-white h-100">
                    <div class="card-body">
                        <h6 class="card-title text-uppercase opacity-75">Movies List</h6>
                        <h2 class="display-6 fw-bold" id="totalMoviesText">0</h2>
                        <p class="mb-0 small">Across all genres</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card shadow-sm border-0 bg-warning text-dark h-100">
                    <div class="card-body">
                        <h6 class="card-title text-uppercase opacity-75">Avg Price</h6>
                        <h2 class="display-6 fw-bold" id="avgTicketPriceText">Rs. 0</h2>
                        <p class="mb-0 small">Per ticket</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Charts Row 1 -->
        <div class="row g-4 mb-4">
            <div class="col-lg-8">
                <div class="card shadow-sm border-0 h-100">
                    <div class="card-header bg-white border-0 py-3">
                        <h5 class="card-title mb-0">Sales Trends (Last 7 Days)</h5>
                    </div>
                    <div class="card-body">
                        <canvas id="salesTrendsChart" height="300"></canvas>
                    </div>
                </div>
            </div>
            <div class="col-lg-4">
                <div class="card shadow-sm border-0 h-100">
                    <div class="card-header bg-white border-0 py-3">
                        <h5 class="card-title mb-0">Ticket Status</h5>
                    </div>
                    <div class="card-body d-flex align-items-center justify-content-center">
                        <div style="width: 100%; max-width: 300px;">
                            <canvas id="ticketStatusChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Charts Row 2: Side by Side -->
        <div class="row g-4 mt-4">
            <div class="col-lg-6">
                <div class="card shadow-sm border-0 h-100">
                    <div class="card-header bg-white border-0 py-3">
                        <h5 class="card-title mb-0">Genre Distribution</h5>
                    </div>
                    <div class="card-body">
                        <canvas id="genreChart" height="250"></canvas>
                    </div>
                </div>
            </div>
            <div class="col-lg-6">
                <div class="card shadow-sm border-0 h-100">
                    <div class="card-header bg-white border-0 py-3">
                        <h5 class="card-title mb-0">Top Performing Movies</h5>
                    </div>
                    <div class="card-body">
                        <canvas id="topMoviesChart" height="250"></canvas>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Data passed from C# code-behind
        const genreDataRaw = <%= GenreDataJson %>;
        const ticketStatusDataRaw = <%= TicketStatusDataJson %>;
        const salesTrendDataRaw = <%= SalesTrendDataJson %>;
        const topMoviesDataRaw = <%= TopMoviesDataJson %>;

        // Process Genre Data
        const genreLabels = Object.keys(genreDataRaw);
        const genreValues = Object.values(genreDataRaw);

        // Process Ticket Status Data
        const statusLabels = Object.keys(ticketStatusDataRaw);
        const statusValues = Object.values(ticketStatusDataRaw);

        // Process Sales Trend Data (Wait to sort by date)
        const sortedDates = Object.keys(salesTrendDataRaw).sort();
        const salesTrendValues = sortedDates.map(date => salesTrendDataRaw[date]);

        // Process Top Movies Data
        const topMovieLabels = Object.keys(topMoviesDataRaw);
        const topMovieValues = Object.values(topMoviesDataRaw);

        // Update Metric Totals
        document.getElementById('totalTicketsText').innerText = statusValues.reduce((a, b) => a + b, 0);
        document.getElementById('totalMoviesText').innerText = genreValues.reduce((a, b) => a + b, 0);
        const totalRev = salesTrendValues.reduce((a, b) => a + b, 0);
        document.getElementById('avgTicketPriceText').innerText = 'Rs. ' + (totalRev / (statusValues.reduce((a, b) => a + b, 0) || 1)).toFixed(2);

        // Render Genre Chart
        new Chart(document.getElementById('genreChart'), {
            type: 'bar',
            data: {
                labels: genreLabels,
                datasets: [{
                    label: 'Number of Movies',
                    data: genreValues,
                    backgroundColor: 'rgba(54, 162, 235, 0.7)',
                    borderColor: 'rgba(54, 162, 235, 1)',
                    borderWidth: 1
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: {
                    y: { beginAtZero: true }
                }
            }
        });

        // Render Ticket Status Chart
        new Chart(document.getElementById('ticketStatusChart'), {
            type: 'doughnut',
            data: {
                labels: statusLabels,
                datasets: [{
                    data: statusValues,
                    backgroundColor: [
                        'rgba(75, 192, 192, 0.7)',
                        'rgba(255, 99, 132, 0.7)',
                        'rgba(255, 206, 86, 0.7)'
                    ]
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: { position: 'bottom' }
                }
            }
        });

        // Render Sales Trends Chart
        new Chart(document.getElementById('salesTrendsChart'), {
            type: 'line',
            data: {
                labels: sortedDates,
                datasets: [{
                    label: 'Daily Sales (Rs.)',
                    data: salesTrendValues,
                    fill: true,
                    backgroundColor: 'rgba(153, 102, 255, 0.2)',
                    borderColor: 'rgba(153, 102, 255, 1)',
                    tension: 0.4,
                    pointRadius: 5,
                    pointBackgroundColor: 'rgba(153, 102, 255, 1)'
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: {
                    y: { beginAtZero: true }
                }
            }
        });

        // Render Top Performing Movies Chart
        new Chart(document.getElementById('topMoviesChart'), {
            type: 'bar',
            data: {
                labels: topMovieLabels,
                datasets: [{
                    label: 'Tickets Sold',
                    data: topMovieValues,
                    backgroundColor: 'rgba(28, 200, 138, 0.7)',
                    borderColor: 'rgba(28, 200, 138, 1)',
                    borderWidth: 1
                }]
            },
            options: {
                indexAxis: 'y',
                responsive: true,
                maintainAspectRatio: false,
                scales: {
                    x: { beginAtZero: true }
                }
            }
        });
    </script>

    <style>
        .card { transition: transform 0.2s ease-in-out; }
        .card:hover { transform: translateY(-5px); }
        .bg-primary { background: linear-gradient(45deg, #4e73df 0%, #224abe 100%) !important; }
        .bg-success { background: linear-gradient(45deg, #1cc88a 0%, #13855c 100%) !important; }
        .bg-info { background: linear-gradient(45deg, #36b9cc 0%, #258391 100%) !important; }
        .bg-warning { background: linear-gradient(45deg, #f6c23e 0%, #dda20a 100%) !important; }
    </style>
</asp:Content>
