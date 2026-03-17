<%@ Page Title="Show Scheduling" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Show.aspx.cs" Inherits="Dwad.Show" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row mb-4">
        <div class="col">
            <h1 class="h3 mb-0 text-gray-800">Show Scheduling</h1>
            <p class="text-muted">Plan and manage movie showtimes.</p>
        </div>
    </div>

    <div class="card shadow mb-4">
        <div class="card-header py-3 d-flex flex-row align-items-center justify-content-between">
            <h6 class="m-0 font-weight-bold text-primary">Scheduled Shows</h6>
            <asp:LinkButton ID="btnShowInsert" runat="server" CssClass="btn btn-primary btn-sm" OnClick="btnShowInsert_Click">
                <i class="bi bi-clock me-1"></i> Add New Showtime
            </asp:LinkButton>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="SHOW_ID" 
                    DataSourceID="SqlDataSource1" CssClass="table table-bordered table-hover text-center align-middle" 
                    GridLines="None">
                    <HeaderStyle CssClass="table-light text-primary" />
                    <Columns>
                        <asp:BoundField DataField="SHOW_ID" HeaderText="Show ID" ReadOnly="True" SortExpression="SHOW_ID" />
                        <asp:BoundField DataField="SHOW_DATE" HeaderText="Date" SortExpression="SHOW_DATE" DataFormatString="{0:MMM dd, yyyy}" />
                        <asp:BoundField DataField="SHOW_TIME" HeaderText="Time" SortExpression="SHOW_TIME" DataFormatString="{0:t}" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton ID="LinkButtonEdit" runat="server" CommandName="Edit" CssClass="btn btn-outline-info btn-sm me-1">
                                    <i class="bi bi-pencil"></i>
                                </asp:LinkButton>
                                <asp:LinkButton ID="LinkButtonDelete" runat="server" CommandName="Delete" CssClass="btn btn-outline-danger btn-sm" OnClientClick="return confirm('Delete this show?');">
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
                <h6 class="m-0 font-weight-bold text-primary">New Show Schedule</h6>
            </div>
            <div class="card-body">
                <asp:FormView ID="FormView1" runat="server" DataKeyNames="SHOW_ID" DataSourceID="SqlDataSource1" DefaultMode="Insert" Width="100%">
                    <InsertItemTemplate>
                        <div class="row g-3">
                            <div class="col-md-4">
                                <label class="form-label">Show ID</label>
                                <asp:TextBox ID="SHOW_IDTextBox" runat="server" CssClass="form-control" Text='<%# Bind("SHOW_ID") %>' />
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Show Date</label>
                                <asp:TextBox ID="SHOW_DATETextBox" runat="server" CssClass="form-control" Text='<%# Bind("SHOW_DATE") %>' TextMode="Date" />
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Show Time</label>
                                <asp:TextBox ID="SHOW_TIMETextBox" runat="server" CssClass="form-control" Text='<%# Bind("SHOW_TIME") %>' TextMode="Time" />
                            </div>
                            <div class="col-12 mt-4">
                                <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" CssClass="btn btn-primary">
                                    <i class="bi bi-save me-1"></i> Schedule Show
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
        DeleteCommand="DELETE FROM &quot;SHOW&quot; WHERE &quot;SHOW_ID&quot; = :SHOW_ID" 
        InsertCommand="INSERT INTO &quot;SHOW&quot; (&quot;SHOW_ID&quot;, &quot;SHOW_DATE&quot;, &quot;SHOW_TIME&quot;) VALUES (:SHOW_ID, :SHOW_DATE, :SHOW_TIME)" 
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
        SelectCommand="SELECT &quot;SHOW_ID&quot;, &quot;SHOW_DATE&quot;, &quot;SHOW_TIME&quot; FROM &quot;SHOW&quot;" 
        UpdateCommand="UPDATE &quot;SHOW&quot; SET &quot;SHOW_DATE&quot; = :SHOW_DATE, &quot;SHOW_TIME&quot; = :SHOW_TIME WHERE &quot;SHOW_ID&quot; = :SHOW_ID">
        <DeleteParameters>
            <asp:Parameter Name="SHOW_ID" Type="String" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="SHOW_ID" Type="String" />
            <asp:Parameter Name="SHOW_DATE" Type="DateTime" />
            <asp:Parameter Name="SHOW_TIME" Type="DateTime" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="SHOW_DATE" Type="DateTime" />
            <asp:Parameter Name="SHOW_TIME" Type="DateTime" />
            <asp:Parameter Name="SHOW_ID" Type="String" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
