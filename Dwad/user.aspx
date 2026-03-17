<%@ Page Title="User Management" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="user.aspx.cs" Inherits="Dwad.user" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row mb-4">
        <div class="col">
            <h1 class="h3 mb-0 text-gray-800">User Management</h1>
            <p class="text-muted">Manage system users, administrators, and staff accounts.</p>
        </div>
    </div>

    <div class="card shadow mb-4">
        <div class="card-header py-3 d-flex flex-row align-items-center justify-content-between">
            <h6 class="m-0 font-weight-bold text-primary">System Users</h6>
            <asp:LinkButton ID="btnShowInsert" runat="server" CssClass="btn btn-primary btn-sm" OnClick="btnShowInsert_Click">
                <i class="bi bi-person-plus me-1"></i> Add New User
            </asp:LinkButton>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="USER_ID" 
                    DataSourceID="SqlDataSource1" CssClass="table table-bordered table-hover text-center align-middle" 
                    GridLines="None">
                    <HeaderStyle CssClass="table-light text-primary" />
                    <Columns>
                        <asp:BoundField DataField="USER_ID" HeaderText="User ID" ReadOnly="True" SortExpression="USER_ID" />
                        <asp:BoundField DataField="USER_NAME" HeaderText="Username" SortExpression="USER_NAME" />
                        <asp:BoundField DataField="USER_ADDRESS" HeaderText="Address" SortExpression="USER_ADDRESS" />
                        <asp:BoundField DataField="USER_CONTACT" HeaderText="Contact" SortExpression="USER_CONTACT" />
                        <asp:BoundField DataField="USER_GMAIL" HeaderText="Gmail" SortExpression="USER_GMAIL" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton ID="LinkButtonEdit" runat="server" CommandName="Edit" CssClass="btn btn-outline-info btn-sm me-1">
                                    <i class="bi bi-pencil"></i>
                                </asp:LinkButton>
                                <asp:LinkButton ID="LinkButtonDelete" runat="server" CommandName="Delete" CssClass="btn btn-outline-danger btn-sm" OnClientClick="return confirm('Remove this user?');">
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
        <div class="card shadow mb-4 border-left-primary">
            <div class="card-header py-3">
                <h6 class="m-0 font-weight-bold text-primary">Register New User</h6>
            </div>
            <div class="card-body">
                <asp:FormView ID="FormView1" runat="server" DataKeyNames="USER_ID" DataSourceID="SqlDataSource1" DefaultMode="Insert" Width="100%">
                    <InsertItemTemplate>
                        <div class="row g-3">
                            <div class="col-md-4">
                                <label class="form-label">User ID</label>
                                <asp:TextBox ID="USER_IDTextBox" runat="server" CssClass="form-control" Text='<%# Bind("USER_ID") %>' />
                            </div>
                            <div class="col-md-8">
                                <label class="form-label">Full Name</label>
                                <asp:TextBox ID="USER_NAMETextBox" runat="server" CssClass="form-control" Text='<%# Bind("USER_NAME") %>' />
                            </div>
                            <div class="col-md-12">
                                <label class="form-label">Address</label>
                                <asp:TextBox ID="USER_ADDRESSTextBox" runat="server" CssClass="form-control" Text='<%# Bind("USER_ADDRESS") %>' />
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Contact Number</label>
                                <asp:TextBox ID="USER_CONTACTTextBox" runat="server" CssClass="form-control" Text='<%# Bind("USER_CONTACT") %>' />
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Gmail</label>
                                <asp:TextBox ID="USER_GMAILTextBox" runat="server" CssClass="form-control" Text='<%# Bind("USER_GMAIL") %>' TextMode="Email" />
                            </div>
                            <div class="col-12 mt-4">
                                <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" CssClass="btn btn-primary">
                                    <i class="bi bi-person-check me-1"></i> Register User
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
        DeleteCommand="DELETE FROM &quot;user&quot; WHERE &quot;USER_ID&quot; = :USER_ID" 
        InsertCommand="INSERT INTO &quot;user&quot; (&quot;USER_ID&quot;, &quot;USER_NAME&quot;, &quot;USER_ADDRESS&quot;, &quot;USER_CONTACT&quot;, &quot;USER_GMAIL&quot;) VALUES (:USER_ID, :USER_NAME, :USER_ADDRESS, :USER_CONTACT, :USER_GMAIL)" 
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
        SelectCommand="SELECT &quot;USER_ID&quot;, &quot;USER_NAME&quot;, &quot;USER_ADDRESS&quot;, &quot;USER_CONTACT&quot;, &quot;USER_GMAIL&quot; FROM &quot;user&quot;" 
        UpdateCommand="UPDATE &quot;user&quot; SET &quot;USER_NAME&quot; = :USER_NAME, &quot;USER_ADDRESS&quot; = :USER_ADDRESS, &quot;USER_CONTACT&quot; = :USER_CONTACT, &quot;USER_GMAIL&quot; = :USER_GMAIL WHERE &quot;USER_ID&quot; = :USER_ID">
        <DeleteParameters>
            <asp:Parameter Name="USER_ID" Type="String" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="USER_ID" Type="String" />
            <asp:Parameter Name="USER_NAME" Type="String" />
            <asp:Parameter Name="USER_ADDRESS" Type="String" />
            <asp:Parameter Name="USER_CONTACT" Type="Decimal" />
            <asp:Parameter Name="USER_GMAIL" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="USER_NAME" Type="String" />
            <asp:Parameter Name="USER_ADDRESS" Type="String" />
            <asp:Parameter Name="USER_CONTACT" Type="Decimal" />
            <asp:Parameter Name="USER_GMAIL" Type="String" />
            <asp:Parameter Name="USER_ID" Type="String" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
