<%@ Page Title="User Ticket Report" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="UserTicket.aspx.cs" Inherits="Dwad.UserTicket" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row mb-4">
        <div class="col">
            <h1 class="h3 mb-0 text-gray-800">User Ticket Report</h1>
            <p class="text-muted">View tickets booked by each user with full show details.</p>
        </div>
    </div>

    <!-- Selection & Filter Card -->
    <div class="card shadow mb-4">
        <div class="card-header py-3">
            <h6 class="m-0 font-weight-bold text-primary">Filter by User &amp; Date Range</h6>
        </div>
        <div class="card-body">
            <div class="row mb-3 g-3">
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Select User</label>
                    <asp:DropDownList ID="ddlUser" runat="server" CssClass="form-select"
                        AutoPostBack="true"
                        DataSourceID="SqlUserList"
                        DataTextField="USER_DISPLAY"
                        DataValueField="USER_ID"
                        AppendDataBoundItems="true"
                        OnSelectedIndexChanged="ddlUser_SelectedIndexChanged">
                        <asp:ListItem Text="(All Users)" Value="ALL" />
                    </asp:DropDownList>
                    <asp:SqlDataSource ID="SqlUserList" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand="SELECT USER_ID, USER_NAME || ' (' || USER_ID || ')' AS USER_DISPLAY FROM &quot;user&quot; ORDER BY USER_NAME" />
                </div>
                <div class="col-md-3">
                    <label class="form-label fw-semibold">From Date</label>
                    <asp:TextBox ID="txtFrom" runat="server" CssClass="form-control" TextMode="Date" AutoPostBack="true" OnTextChanged="txtFrom_TextChanged" />
                </div>
                <div class="col-md-3">
                    <label class="form-label fw-semibold">To Date</label>
                    <asp:TextBox ID="txtTo" runat="server" CssClass="form-control" TextMode="Date" AutoPostBack="true" />
                </div>
                <div class="col-md-2 d-flex align-items-end">
                    <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-outline-secondary w-100" OnClick="btnClear_Click" />
                </div>
            </div>
        </div>
    </div>

    <!-- Ticket History Card (Includes User Info) -->
    <div class="card shadow mb-4">
        <div class="card-header py-3">
            <h6 class="m-0 font-weight-bold text-primary">User Ticket History</h6>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                    DataKeyNames="TICKET_ID" DataSourceID="SqlDataSource1"
                    CssClass="table table-bordered table-hover text-center align-middle"
                    GridLines="None"
                    EmptyDataText="No tickets found for this user in the selected period.">
                    <HeaderStyle CssClass="table-light text-primary" />
                    <Columns>
                        <asp:BoundField DataField="USER_ID"             HeaderText="User ID" />
                        <asp:BoundField DataField="USER_NAME"           HeaderText="Name" />
                        <asp:BoundField DataField="TICKET_ID"           HeaderText="Ticket ID" />
                        <asp:BoundField DataField="MOVIE_TITLE"         HeaderText="Movie" />
                        <asp:BoundField DataField="MOVIE_GENRE"         HeaderText="Genre" />
                        <asp:BoundField DataField="MOVIE_LANGUAGE"      HeaderText="Language" />
                        <asp:BoundField DataField="THEATER_NAME"        HeaderText="Theater" />
                        <asp:BoundField DataField="HALL_NAME"           HeaderText="Hall" />
                        <asp:BoundField DataField="SHOW_DATE"           HeaderText="Show Date"    DataFormatString="{0:MMM dd, yyyy}" />
                        <asp:BoundField DataField="SHOW_TIME"           HeaderText="Show Time"    DataFormatString="{0:t}" />
                        <asp:BoundField DataField="TICKET_PRICE"        HeaderText="Price"        DataFormatString="Rs. {0:N2}" />
                        <asp:BoundField DataField="TICKET_PAYMENT"      HeaderText="Payment"      DataFormatString="Rs. {0:N2}" />
                        <asp:BoundField DataField="TICKET_STATUS"       HeaderText="Status" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT U.user_id, U.user_name, U.user_gmail,
       T.ticket_id, T.ticket_price, T.ticket_status,
       T.ticket_booking_time, T.ticket_payment,
       M.movie_title, M.movie_genre, M.movie_language,
       H.hall_name, TH.theater_name,
       S.show_date, S.show_time
FROM ticket_user TU
JOIN &quot;user&quot; U ON TRIM(TU.user_id) = TRIM(U.user_id)
JOIN TICKET T ON TRIM(TU.ticket_id) = TRIM(T.ticket_id)
LEFT JOIN hmts_user HU ON TRIM(TU.show_id) = TRIM(HU.show_id)
    AND TRIM(TU.movie_id) = TRIM(HU.movie_id)
    AND TRIM(TU.hall_id)  = TRIM(HU.hall_id)
LEFT JOIN MOVIE   M  ON HU.movie_id   = M.movie_id
LEFT JOIN HALL    H  ON HU.hall_id    = H.hall_id
LEFT JOIN THEATER TH ON HU.theater_id = TH.theater_id
LEFT JOIN SHOW    S  ON HU.show_id    = S.show_id
WHERE (:p_user1 = 'ALL' OR TRIM(TU.user_id) = TRIM(:p_user2))
  AND (Length(:p_from1) IS NULL OR TRUNC(S.show_date) &gt;= TO_DATE(:p_from2, 'YYYY-MM-DD'))
  AND (Length(:p_to1) IS NULL OR TRUNC(S.show_date) &lt;= TO_DATE(:p_to2, 'YYYY-MM-DD'))
ORDER BY S.show_date DESC, S.show_time DESC">
        <SelectParameters>
            <asp:ControlParameter Name="p_user1" ControlID="ddlUser" PropertyName="SelectedValue" />
            <asp:ControlParameter Name="p_user2" ControlID="ddlUser" PropertyName="SelectedValue" />
            <asp:ControlParameter Name="p_from1" ControlID="txtFrom" PropertyName="Text" />
            <asp:ControlParameter Name="p_from2" ControlID="txtFrom" PropertyName="Text" />
            <asp:ControlParameter Name="p_to1"   ControlID="txtTo"   PropertyName="Text" />
            <asp:ControlParameter Name="p_to2"   ControlID="txtTo"   PropertyName="Text" />
        </SelectParameters>
    </asp:SqlDataSource>

    <!-- User Detail Summary Box (Small Square Box) -->
    <div id="divUserSummary" runat="server" visible="false" class="mt-2 mb-4">
        <div class="card shadow-sm border-left-info" style="width: 280px; height: 120px; border-left: 0.25rem solid #36b9cc !important;">
            <div class="card-body py-2 px-3">
                <div class="row no-gutters align-items-center">
                    <div class="col">
                        <div class="text-xs font-weight-bold text-info text-uppercase mb-1" style="font-size: 0.7rem;">
                            User Profile Summary</div>
                        <asp:FormView ID="fvUserSummary" runat="server" DataSourceID="SqlUserSummary" Width="100%">
                            <ItemTemplate>
                                <div class="h6 mb-1 font-weight-bold text-gray-800" style="font-size: 0.95rem;"><%# Eval("USER_NAME") %></div>
                                <div class="text-muted" style="font-size: 0.8rem;">
                                    <strong>ID:</strong> <%# Eval("USER_ID") %><br />
                                    <%# Eval("USER_GMAIL") %>
                                </div>
                            </ItemTemplate>
                        </asp:FormView>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlUserSummary" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT USER_ID, USER_NAME, USER_GMAIL FROM &quot;user&quot; WHERE USER_ID = :p_summary_uid">
        <SelectParameters>
            <asp:ControlParameter Name="p_summary_uid" ControlID="ddlUser" PropertyName="SelectedValue" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
