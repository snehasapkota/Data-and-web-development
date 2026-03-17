<%@ Page Title="Hall Management" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Hall.aspx.cs" Inherits="Dwad.Hall" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row mb-4">
        <div class="col">
            <h1 class="h3 mb-0 text-gray-800">Hall Management</h1>
            <p class="text-muted">Configure cinema halls and their seating capacities.</p>
        </div>
    </div>

    <div class="card shadow mb-4">
        <div class="card-header py-3 d-flex flex-row align-items-center justify-content-between">
            <h6 class="m-0 font-weight-bold text-primary">Hall List</h6>
            <asp:LinkButton ID="btnShowInsert" runat="server" CssClass="btn btn-primary btn-sm" OnClick="btnShowInsert_Click">
                <i class="bi bi-plus-lg me-1"></i> Add New Hall
            </asp:LinkButton>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="HALL_ID" 
                    DataSourceID="SqlDataSource1" CssClass="table table-bordered table-hover text-center align-middle" 
                    GridLines="None">
                    <HeaderStyle CssClass="table-light text-primary" />
                    <Columns>
                        <asp:BoundField DataField="HALL_ID" HeaderText="Hall ID" ReadOnly="True" SortExpression="HALL_ID" />
                        <asp:BoundField DataField="HALL_NAME" HeaderText="Hall Name" SortExpression="HALL_NAME" />
                        <asp:BoundField DataField="HALL_CAPACITY" HeaderText="Capacity" SortExpression="HALL_CAPACITY" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton ID="LinkButtonEdit" runat="server" CommandName="Edit" CssClass="btn btn-outline-info btn-sm me-1">
                                    <i class="bi bi-pencil"></i>
                                </asp:LinkButton>
                                <asp:LinkButton ID="LinkButtonDelete" runat="server" CommandName="Delete" CssClass="btn btn-outline-danger btn-sm" OnClientClick="return confirm('Delete this hall?');">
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
                <h6 class="m-0 font-weight-bold text-primary">Create New Hall</h6>
            </div>
            <div class="card-body">
                <asp:FormView ID="FormView1" runat="server" DataKeyNames="HALL_ID" DataSourceID="SqlDataSource1" DefaultMode="Insert" Width="100%">
                    <InsertItemTemplate>
                        <div class="row g-3">
                            <div class="col-md-4">
                                <label class="form-label">Hall ID</label>
                                <asp:TextBox ID="HALL_IDTextBox" runat="server" CssClass="form-control" Text='<%# Bind("HALL_ID") %>' />
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Hall Name</label>
                                <asp:TextBox ID="HALL_NAMETextBox" runat="server" CssClass="form-control" Text='<%# Bind("HALL_NAME") %>' />
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Seating Capacity</label>
                                <asp:TextBox ID="HALL_CAPACITYTextBox" runat="server" CssClass="form-control" Text='<%# Bind("HALL_CAPACITY") %>' TextMode="Number" />
                            </div>
                            <div class="col-12 mt-4">
                                <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" CssClass="btn btn-primary">
                                    <i class="bi bi-plus-circle me-1"></i> Register Hall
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
        DeleteCommand="DELETE FROM &quot;HALL&quot; WHERE &quot;HALL_ID&quot; = :HALL_ID" 
        InsertCommand="INSERT INTO &quot;HALL&quot; (&quot;HALL_ID&quot;, &quot;HALL_NAME&quot;, &quot;HALL_CAPACITY&quot;) VALUES (:HALL_ID, :HALL_NAME, :HALL_CAPACITY)" 
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
        SelectCommand="SELECT &quot;HALL_ID&quot;, &quot;HALL_NAME&quot;, &quot;HALL_CAPACITY&quot; FROM &quot;HALL&quot;" 
        UpdateCommand="UPDATE &quot;HALL&quot; SET &quot;HALL_NAME&quot; = :HALL_NAME, &quot;HALL_CAPACITY&quot; = :HALL_CAPACITY WHERE &quot;HALL_ID&quot; = :HALL_ID">
        <DeleteParameters>
            <asp:Parameter Name="HALL_ID" Type="String" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="HALL_ID" Type="String" />
            <asp:Parameter Name="HALL_NAME" Type="String" />
            <asp:Parameter Name="HALL_CAPACITY" Type="Decimal" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="HALL_NAME" Type="String" />
            <asp:Parameter Name="HALL_CAPACITY" Type="Decimal" />
            <asp:Parameter Name="HALL_ID" Type="String" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
