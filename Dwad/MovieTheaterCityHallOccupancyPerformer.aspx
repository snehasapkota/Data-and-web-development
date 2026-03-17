<%@ Page Title="Theater Occupancy Report" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MovieTheaterCityHallOccupancyPerformer.aspx.cs" Inherits="Dwad.MovieTheaterCityHallOccupancyPerformer" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row mb-4">
        <div class="col">
            <h1 class="h3 mb-0 text-gray-800">Top 3 Theaters by Seat Occupancy</h1>
            <p class="text-muted">Find the three busiest theaters for any given movie, ranked by paid ticket occupancy.</p>
        </div>
    </div>

    <div class="card shadow mb-4">
        <div class="card-header py-3">
            <h6 class="m-0 font-weight-bold text-primary">Filter by Movie</h6>
        </div>
        <div class="card-body">
            <div class="row mb-3">
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Select Movie</label>
                    <asp:DropDownList ID="ddlMovie" runat="server" CssClass="form-select"
                        AutoPostBack="true"
                        DataSourceID="SqlMovieList"
                        DataTextField="MOVIE_TITLE"
                        DataValueField="MOVIE_ID" />
                    <asp:SqlDataSource ID="SqlMovieList" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand='SELECT "MOVIE_ID", "MOVIE_TITLE" FROM "MOVIE" ORDER BY "MOVIE_TITLE"' />
                </div>
            </div>

            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server"
                    DataSourceID="SqlDataSource1"
                    AutoGenerateColumns="false"
                    CssClass="table table-bordered table-hover text-center align-middle"
                    GridLines="None"
                    EmptyDataText="No paid ticket data found for this movie.">
                    <HeaderStyle CssClass="table-light text-primary" />
                    <Columns>
                        <asp:BoundField DataField="THEATER_NAME"      HeaderText="Theater Name" />
                        <asp:BoundField DataField="THEATER_CITY_HALL" HeaderText="City / Hall" />
                        <asp:BoundField DataField="HALL_CAPACITY"     HeaderText="Hall Capacity" />
                        <asp:BoundField DataField="PAID_TICKETS"      HeaderText="Paid Tickets" />
                        <asp:BoundField DataField="OCCUPANCY_PCT"     HeaderText="Occupancy %" DataFormatString="{0:F2}%" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

   <asp:SqlDataSource ID="SqlDataSource1" runat="server"
    ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
    ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
    SelectCommand="SELECT theater_name, theater_city_hall, hall_capacity,
        paid_tickets,
        ROUND(paid_tickets * 100.0 / hall_capacity, 2) AS occupancy_pct
        FROM (
            SELECT TH.theater_name,
                   TH.theater_city_hall,
                   H.hall_capacity,
                   COUNT(T.ticket_id) AS paid_tickets
            FROM theater TH
            JOIN hmts_user HU ON HU.theater_id = TH.theater_id
            JOIN hall H ON H.hall_id = HU.hall_id
            JOIN ticket_user TU ON TU.theater_id = HU.theater_id
                AND TU.movie_id = HU.movie_id
                AND TU.hall_id  = HU.hall_id
                AND TU.show_id  = HU.show_id
            JOIN ticket T ON T.ticket_id = TU.ticket_id
            WHERE HU.movie_id = :movie_id
              AND T.ticket_payment &gt; 0
            GROUP BY TH.theater_name, TH.theater_city_hall, H.hall_capacity
            ORDER BY (COUNT(T.ticket_id) * 100.0 / H.hall_capacity) DESC
        ) WHERE ROWNUM &lt;= 3">
    <SelectParameters>
        <asp:ControlParameter Name="movie_id"
            ControlID="ddlMovie"
            PropertyName="SelectedValue"
            DefaultValue="M002" />
    </SelectParameters>
</asp:SqlDataSource>
</asp:Content>