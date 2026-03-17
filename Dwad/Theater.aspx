<%@ Page Title="Theater Management" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Theater.aspx.cs" Inherits="Dwad.Theater" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row mb-4">
        <div class="col">
            <h1 class="h3 mb-0 text-gray-800">Theater Management</h1>
            <p class="text-muted">Manage your cinema locations and theaters.</p>
        </div>
    </div>

    <div class="card shadow mb-4">
        <div class="card-header py-3 d-flex flex-row align-items-center justify-content-between">
            <h6 class="m-0 font-weight-bold text-primary">Theater List</h6>
            <asp:LinkButton ID="btnShowInsert" runat="server" CssClass="btn btn-primary btn-sm" OnClick="btnShowInsert_Click">
                <i class="bi bi-plus-lg me-1"></i> Add Theater
            </asp:LinkButton>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="THEATER_ID" 
                    DataSourceID="SqlDataSource1" CssClass="table table-bordered table-hover text-center align-middle" 
                    GridLines="None">
                    <HeaderStyle CssClass="table-light text-primary" />
                    <Columns>
                        <asp:BoundField DataField="THEATER_ID" HeaderText="Theater ID" ReadOnly="True" SortExpression="THEATER_ID" />
                        <asp:BoundField DataField="THEATER_NAME" HeaderText="Theater Name" SortExpression="THEATER_NAME" />
                        <asp:BoundField DataField="THEATER_CITY_HALL" HeaderText="Location / City Hall" SortExpression="THEATER_CITY_HALL" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton ID="LinkButtonEdit" runat="server" CommandName="Edit" CssClass="btn btn-outline-info btn-sm me-1">
                                    <i class="bi bi-pencil"></i>
                                </asp:LinkButton>
                                <asp:LinkButton ID="LinkButtonDelete" runat="server" CommandName="Delete" CssClass="btn btn-outline-danger btn-sm" OnClientClick="return confirm('Delete this theater?');">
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
        <div class="card shadow mb-4 border-left-info">
            <div class="card-header py-3">
                <h6 class="m-0 font-weight-bold text-info">Add New Theater</h6>
            </div>
            <div class="card-body">
                <asp:FormView ID="FormView1" runat="server" DataKeyNames="THEATER_ID" DataSourceID="SqlDataSource1" DefaultMode="Insert" Width="100%">
                    <InsertItemTemplate>
                        <div class="row g-3">
                            <div class="col-md-4">
                                <label class="form-label">Theater ID</label>
                                <asp:TextBox ID="THEATER_IDTextBox" runat="server" CssClass="form-control" Text='<%# Bind("THEATER_ID") %>' />
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Theater Name</label>
                                <asp:TextBox ID="THEATER_NAMETextBox" runat="server" CssClass="form-control" Text='<%# Bind("THEATER_NAME") %>' />
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Location / City Hall</label>
                                <asp:TextBox ID="THEATER_CITY_HALLTextBox" runat="server" CssClass="form-control" Text='<%# Bind("THEATER_CITY_HALL") %>' />
                            </div>
                            <div class="col-12 mt-4">
                                <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" CssClass="btn btn-info text-white">
                                    <i class="bi bi-plus-circle me-1"></i> Add Theater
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
        DeleteCommand="DELETE FROM &quot;THEATER&quot; WHERE &quot;THEATER_ID&quot; = :THEATER_ID" 
        InsertCommand="INSERT INTO &quot;THEATER&quot; (&quot;THEATER_ID&quot;, &quot;THEATER_NAME&quot;, &quot;THEATER_CITY_HALL&quot;) VALUES (:THEATER_ID, :THEATER_NAME, :THEATER_CITY_HALL)" 
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
        SelectCommand="SELECT &quot;THEATER_ID&quot;, &quot;THEATER_NAME&quot;, &quot;THEATER_CITY_HALL&quot; FROM &quot;THEATER&quot;" 
        UpdateCommand="UPDATE &quot;THEATER&quot; SET &quot;THEATER_NAME&quot; = :THEATER_NAME, &quot;THEATER_CITY_HALL&quot; = :THEATER_CITY_HALL WHERE &quot;THEATER_ID&quot; = :THEATER_ID">
        <DeleteParameters>
            <asp:Parameter Name="THEATER_ID" Type="String" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="THEATER_ID" Type="String" />
            <asp:Parameter Name="THEATER_NAME" Type="String" />
            <asp:Parameter Name="THEATER_CITY_HALL" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="THEATER_NAME" Type="String" />
            <asp:Parameter Name="THEATER_CITY_HALL" Type="String" />
            <asp:Parameter Name="THEATER_ID" Type="String" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
