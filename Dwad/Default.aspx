<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Dwad._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <div class="p-5 mb-4 bg-light rounded-3 shadow-sm border">
            <div class="container-fluid py-5">
                <h1 class="display-5 fw-bold text-primary">Welcome to Kumari Cinemas</h1>
                <p class="col-md-8 fs-4 text-muted">Manage your movie catalog, theater halls, and ticket bookings with our modern, premium management system. Experience efficiency and style in one place.</p>
                <div class="d-flex gap-2">
                    <a href="~/Dashboard" runat="server" class="btn btn-primary btn-lg px-4">
                        <i class="bi bi-speedometer2 me-1"></i> Go to Dashboard
                    </a>
                    <a href="~/Movie" runat="server" class="btn btn-outline-secondary btn-lg px-4">
                        View Movies
                    </a>
                </div>
            </div>
        </div>

        <div class="row align-items-md-stretch">
            <div class="col-md-6 mb-4">
                <div class="h-100 p-5 text-white bg-dark rounded-3 shadow-sm">
                    <h2>Ticket Management</h2>
                    <p>Track real-time ticket sales, manage booking statuses, and analyze revenue trends through our interactive dashboards.</p>
                    <a href="~/Ticket" runat="server" class="btn btn-outline-light">Bookings</a>
                </div>
            </div>
            <div class="col-md-6 mb-4">
                <div class="h-100 p-5 bg-light border rounded-3 shadow-sm">
                    <h2>Facility Control</h2>
                    <p>Organize theater halls, schedule showtimes, and manage user accounts across all your cinema locations with ease.</p>
                    <a href="~/Hall" runat="server" class="btn btn-outline-primary">Manage Facilities</a>
                </div>
            </div>
        </div>
    </main>

</asp:Content>
