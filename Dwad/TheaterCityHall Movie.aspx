<%@ Page Title="Theater Schedule" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TheaterCityHall Movie.aspx.cs" Inherits="Dwad.TheaterCityHall_Movie" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row mb-4">
        <div class="col">
            <h1 class="h3 mb-0 text-gray-800">Theater Schedule Report</h1>
            <p class="text-muted">View movies and shows running at each theater location.</p>
        </div>
    </div>

    <div class="card shadow mb-4">
        <div class="card-header py-3">
            <h6 class="m-0 font-weight-bold text-primary">Filter by Theater</h6>
        </div>
        <div class="card-body">
            <div class="row mb-3">
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Select Theater</label>
                    <asp:DropDownList ID="ddlTheater" runat="server" CssClass="form-select"
                        AutoPostBack="true"
                        DataSourceID="SqlTheaterList"
                        DataTextField="THEATER_NAME"
                        DataValueField="THEATER_ID" />
                    <asp:SqlDataSource ID="SqlTheaterList" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand='SELECT "THEATER_ID", "THEATER_NAME" FROM "THEATER" ORDER BY "THEATER_NAME"' />
                </div>
            </div>

            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                    DataKeyNames="THEATER_ID,MOVIE_ID" DataSourceID="SqlDataSource1"
                    CssClass="table table-bordered table-hover text-center align-middle"
                    GridLines="None" EmptyDataText="No shows found for this theater.">
                    <HeaderStyle CssClass="table-light text-primary" />
                    <Columns>
                        <asp:BoundField DataField="THEATER_ID"        HeaderText="Theater ID"   ReadOnly="True" SortExpression="THEATER_ID" />
                        <asp:BoundField DataField="THEATER_NAME"      HeaderText="Theater"      SortExpression="THEATER_NAME" />
                        <asp:BoundField DataField="THEATER_CITY_HALL" HeaderText="City / Hall"  SortExpression="THEATER_CITY_HALL" />
                        <asp:BoundField DataField="MOVIE_ID"          HeaderText="Movie ID"     ReadOnly="True" SortExpression="MOVIE_ID" />
                        <asp:BoundField DataField="MOVIE_TITLE"       HeaderText="Movie"        SortExpression="MOVIE_TITLE" />
                        <asp:BoundField DataField="MOVIE_GENRE"       HeaderText="Genre"        SortExpression="MOVIE_GENRE" />
                        <asp:BoundField DataField="MOVIE_LANGUAGE"    HeaderText="Language"     SortExpression="MOVIE_LANGUAGE" />
                        <asp:BoundField DataField="SHOW_DATE"         HeaderText="Show Date"    SortExpression="SHOW_DATE"  DataFormatString="{0:MMM dd, yyyy}" />
                        <asp:BoundField DataField="SHOW_TIME"         HeaderText="Show Time"    SortExpression="SHOW_TIME"  DataFormatString="{0:t}" />
                        <asp:BoundField DataField="HALL_NAME"         HeaderText="Hall"         SortExpression="HALL_NAME" />
                        <asp:BoundField DataField="HALL_CAPACITY"     HeaderText="Capacity"     SortExpression="HALL_CAPACITY" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT TH.theater_id, TH.theater_name, TH.theater_city_hall,
       M.movie_id, M.movie_title, M.movie_genre, M.movie_language,
       S.show_date, S.show_time, H.hall_name, H.hall_capacity
FROM theater TH
JOIN hmts_user HU ON TH.theater_id = HU.theater_id
JOIN movie M ON HU.movie_id = M.movie_id
JOIN show S ON HU.show_id = S.show_id
JOIN hall H ON HU.hall_id = H.hall_id
WHERE TH.theater_id = :selectedTheaterID
ORDER BY S.show_date, S.show_time">
        <SelectParameters>
            <asp:ControlParameter Name="selectedTheaterID" ControlID="ddlTheater" PropertyName="SelectedValue" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
