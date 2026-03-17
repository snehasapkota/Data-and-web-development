<%@ Page Title="Ticket Management" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Ticket.aspx.cs" Inherits="Dwad.Ticket" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row mb-4">
        <div class="col">
            <h1 class="h3 mb-0 text-gray-800">Ticket Management</h1>
            <p class="text-muted">Track sales and manage booking statuses.</p>
        </div>
    </div>

    <div class="card shadow mb-4">
        <div class="card-header py-3 d-flex flex-row align-items-center justify-content-between">
            <h6 class="m-0 font-weight-bold text-primary">Ticket List</h6>
            <asp:LinkButton ID="btnShowInsert" runat="server" CssClass="btn btn-primary btn-sm" OnClick="btnShowInsert_Click">
                <i class="bi bi-plus-lg me-1"></i> New Booking
            </asp:LinkButton>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="TICKET_ID" 
                    DataSourceID="SqlDataSource1" CssClass="table table-bordered table-hover text-center align-middle" 
                    GridLines="None">
                    <HeaderStyle CssClass="table-light text-primary" />
                    <Columns>
                        <asp:BoundField DataField="TICKET_ID" HeaderText="Ticket ID" ReadOnly="True" SortExpression="TICKET_ID" />
                        <asp:BoundField DataField="TICKET_PRICE" HeaderText="Price" SortExpression="TICKET_PRICE" DataFormatString="Rs. {0:N2}" />
                        <asp:TemplateField HeaderText="Status" SortExpression="TICKET_STATUS">
                            <ItemTemplate>
                                <span class='<%# GetStatusClass(Eval("TICKET_STATUS").ToString()) %>'>
                                    <%# Eval("TICKET_STATUS") %>
                                </span>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select form-select-sm"
                                    SelectedValue='<%# Bind("TICKET_STATUS") %>'>
                                    <asp:ListItem Text="-- Select --" Value="" />
                                    <asp:ListItem Text="Booked"    Value="Booked" />
                                    <asp:ListItem Text="Cancelled" Value="Cancelled" />
                                    <asp:ListItem Text="Pending"   Value="Pending" />
                                </asp:DropDownList>
                            </EditItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="TICKET_BOOKING_TIME" HeaderText="Booking Time" SortExpression="TICKET_BOOKING_TIME" DataFormatString="{0:MMM dd, HH:mm}" />
                        <asp:BoundField DataField="TICKET_PAYMENT" HeaderText="Payment" SortExpression="TICKET_PAYMENT" DataFormatString="Rs. {0:N2}" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton ID="LinkButtonEdit" runat="server" CommandName="Edit" CssClass="btn btn-outline-info btn-sm me-1">
                                    <i class="bi bi-pencil"></i>
                                </asp:LinkButton>
                                <asp:LinkButton ID="LinkButtonDelete" runat="server" CommandName="Delete" CssClass="btn btn-outline-danger btn-sm" OnClientClick="return confirm('Delete this ticket?');">
                                    <i class="bi bi-trash"></i>
                                </asp:LinkButton>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:LinkButton ID="LinkButtonUpdate" runat="server" CommandName="Update" CssClass="btn btn-success btn-sm me-1">
                                    <i class="bi bi-check-lg"></i>
                                </asp:LinkButton>
                                <asp:LinkButton ID="LinkButtonCancel" runat="server" CommandName="Cancel" CssClass="btn btn-secondary btn-sm">
                                    <i class="bi bi-x-lg"></i>
                                </asp:LinkButton>
                            </EditItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <div id="insertPanel" runat="server" visible="false">
        <div class="card shadow mb-4 border-left-success">
            <div class="card-header py-3">
                <h6 class="m-0 font-weight-bold text-success">New Ticket Booking</h6>
            </div>
            <div class="card-body">
                <asp:FormView ID="FormView1" runat="server" DataKeyNames="TICKET_ID" DataSourceID="SqlDataSource1" DefaultMode="Insert" Width="100%">
                    <InsertItemTemplate>
                        <div class="row g-3">
                            <div class="col-md-4">
                                <label class="form-label">Ticket ID</label>
                                <asp:TextBox ID="TICKET_IDTextBox" runat="server" CssClass="form-control" Text='<%# Bind("TICKET_ID") %>' />
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Price</label>
                                <asp:TextBox ID="TICKET_PRICETextBox" runat="server" CssClass="form-control" Text='<%# Bind("TICKET_PRICE") %>' />
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Status</label>
                                <asp:DropDownList ID="TICKET_STATUSTextBox" runat="server" CssClass="form-select" SelectedValue='<%# Bind("TICKET_STATUS") %>'>
                                    <asp:ListItem Text="Booked" Value="Booked" />
                                    <asp:ListItem Text="Cancelled" Value="Cancelled" />
                                    <asp:ListItem Text="Pending" Value="Pending" />
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Booking Time</label>
                                <asp:TextBox ID="TICKET_BOOKING_TIMETextBox" runat="server" CssClass="form-control" Text='<%# Bind("TICKET_BOOKING_TIME") %>' TextMode="DateTimeLocal" />
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Payment Received</label>
                                <asp:TextBox ID="TICKET_PAYMENTTextBox" runat="server" CssClass="form-control" Text='<%# Bind("TICKET_PAYMENT") %>' />
                            </div>
                            <div class="col-12 mt-4">
                                <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" CssClass="btn btn-success">
                                    <i class="bi bi-check2-circle me-1"></i> Book Ticket
                                </asp:LinkButton>
                                <asp:LinkButton ID="InsertCancelButton" runat="server" OnClick="btnCloseInsert_Click" CssClass="btn btn-outline-secondary ms-2">
                                    Cancel
                                </asp:LinkButton>
                            </div>
                        </div>
                    </InsertItemTemplate>
                </asp:FormView>
            </div>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
        DeleteCommand="DELETE FROM &quot;TICKET&quot; WHERE &quot;TICKET_ID&quot; = :TICKET_ID" 
        InsertCommand="INSERT INTO &quot;TICKET&quot; (&quot;TICKET_ID&quot;, &quot;TICKET_PRICE&quot;, &quot;TICKET_STATUS&quot;, &quot;TICKET_BOOKING_TIME&quot;, &quot;TICKET_PAYMENT&quot;) VALUES (:TICKET_ID, :TICKET_PRICE, :TICKET_STATUS, :TICKET_BOOKING_TIME, :TICKET_PAYMENT)" 
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
        SelectCommand="SELECT &quot;TICKET_ID&quot;, &quot;TICKET_PRICE&quot;, &quot;TICKET_STATUS&quot;, &quot;TICKET_BOOKING_TIME&quot;, &quot;TICKET_PAYMENT&quot; FROM &quot;TICKET&quot;" 
        UpdateCommand="UPDATE &quot;TICKET&quot; SET &quot;TICKET_PRICE&quot; = :TICKET_PRICE, &quot;TICKET_STATUS&quot; = :TICKET_STATUS, &quot;TICKET_BOOKING_TIME&quot; = :TICKET_BOOKING_TIME, &quot;TICKET_PAYMENT&quot; = :TICKET_PAYMENT WHERE &quot;TICKET_ID&quot; = :TICKET_ID">
        <DeleteParameters>
            <asp:Parameter Name="TICKET_ID" Type="String" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="TICKET_ID" Type="String" />
            <asp:Parameter Name="TICKET_PRICE" Type="Decimal" />
            <asp:Parameter Name="TICKET_STATUS" Type="String" />
            <asp:Parameter Name="TICKET_BOOKING_TIME" Type="DateTime" />
            <asp:Parameter Name="TICKET_PAYMENT" Type="Decimal" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="TICKET_PRICE" Type="Decimal" />
            <asp:Parameter Name="TICKET_STATUS" Type="String" />
            <asp:Parameter Name="TICKET_BOOKING_TIME" Type="DateTime" />
            <asp:Parameter Name="TICKET_PAYMENT" Type="Decimal" />
            <asp:Parameter Name="TICKET_ID" Type="String" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
