<%@ Page Title="Movie Management" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Movie.aspx.cs" Inherits="Dwad.Movie" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row mb-4">
        <div class="col">
            <h1 class="h3 mb-0 text-gray-800">Movie Management</h1>
            <p class="text-muted">Manage your film catalog and details.</p>
        </div>
    </div>

    <div class="card shadow mb-4">
        <div class="card-header py-3 d-flex flex-row align-items-center justify-content-between">
            <h6 class="m-0 font-weight-bold text-primary">Movie List</h6>
            <asp:LinkButton ID="btnShowInsert" runat="server" CssClass="btn btn-primary btn-sm" OnClick="btnShowInsert_Click">
                <i class="bi bi-plus-lg me-1"></i> Add New Movie
            </asp:LinkButton>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="MOVIE_ID" 
                    DataSourceID="SqlDataSource1" CssClass="table table-bordered table-hover text-center align-middle" 
                    GridLines="None">
                    <HeaderStyle CssClass="table-light text-primary" />
                    <Columns>
                        <asp:BoundField DataField="MOVIE_ID" HeaderText="ID" ReadOnly="True" SortExpression="MOVIE_ID" />
                        <asp:BoundField DataField="MOVIE_TITLE" HeaderText="Title" SortExpression="MOVIE_TITLE" />
                        <asp:BoundField DataField="MOVIE_DURATION" HeaderText="Duration (min)" SortExpression="MOVIE_DURATION" />
                        <asp:BoundField DataField="MOVIE_GENRE" HeaderText="Genre" SortExpression="MOVIE_GENRE" />
                        <asp:BoundField DataField="MOVIE_LANGUAGE" HeaderText="Language" SortExpression="MOVIE_LANGUAGE" />
                        <asp:BoundField DataField="MOVIE_RELEASEDATE" HeaderText="Release Date" SortExpression="MOVIE_RELEASEDATE" DataFormatString="{0:MMM dd, yyyy}" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton ID="LinkButtonEdit" runat="server" CommandName="Edit" CssClass="btn btn-outline-info btn-sm me-1">
                                    <i class="bi bi-pencil"></i>
                                </asp:LinkButton>
                                <asp:LinkButton ID="LinkButtonDelete" runat="server" CommandName="Delete" CssClass="btn btn-outline-danger btn-sm" OnClientClick="return confirm('Are you sure you want to delete this movie?');">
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

    <!-- Hidden Field to toggle Insert form visibility -->
    <asp:HiddenField ID="hfShowInsert" runat="server" Value="false" />

    <div id="insertPanel" runat="server" visible="false">
        <div class="card shadow mb-4 border-left-primary">
            <div class="card-header py-3">
                <h6 class="m-0 font-weight-bold text-primary">Add New Movie</h6>
            </div>
            <div class="card-body">
                <asp:Label ID="lblError" runat="server" CssClass="alert alert-danger d-block mb-3" Visible="false"></asp:Label>
                <asp:FormView ID="FormView1" runat="server" DataKeyNames="MOVIE_ID" DataSourceID="SqlDataSource1" DefaultMode="Insert" Width="100%">
                    <InsertItemTemplate>
                        <div class="row g-3">
                            <div class="col-md-4">
                                <label class="form-label">Movie ID</label>
                                <asp:TextBox ID="MOVIE_IDTextBox" runat="server" CssClass="form-control" Text='<%# Bind("MOVIE_ID") %>' />
                            </div>
                            <div class="col-md-8">
                                <label class="form-label">Title</label>
                                <asp:TextBox ID="MOVIE_TITLETextBox" runat="server" CssClass="form-control" Text='<%# Bind("MOVIE_TITLE") %>' />
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Duration</label>
                                <asp:TextBox ID="MOVIE_DURATIONTextBox" runat="server" CssClass="form-control" Text='<%# Bind("MOVIE_DURATION") %>' placeholder="Minutes" />
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Genre</label>
                                <asp:TextBox ID="MOVIE_GENRETextBox" runat="server" CssClass="form-control" Text='<%# Bind("MOVIE_GENRE") %>' />
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Language</label>
                                <asp:TextBox ID="MOVIE_LANGUAGETextBox" runat="server" CssClass="form-control" Text='<%# Bind("MOVIE_LANGUAGE") %>' />
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Release Date</label>
                                <asp:TextBox ID="MOVIE_RELEASEDATETextBox" runat="server" CssClass="form-control" Text='<%# Bind("MOVIE_RELEASEDATE") %>' TextMode="Date" />
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Show Date/Time</label>
                                <asp:TextBox ID="MOVIE_DATETIMETextBox" runat="server" CssClass="form-control" Text='<%# Bind("MOVIE_DATETIME") %>' TextMode="DateTimeLocal" />
                            </div>
                            <div class="col-12 mt-4">
                                <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" CssClass="btn btn-primary">
                                    <i class="bi bi-save me-1"></i> Save Movie
                                </asp:LinkButton>
                                <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" OnClick="btnCloseInsert_Click" CssClass="btn btn-outline-secondary ms-2">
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
        DeleteCommand="DELETE FROM &quot;MOVIE&quot; WHERE &quot;MOVIE_ID&quot; = :MOVIE_ID" 
        InsertCommand="INSERT INTO &quot;MOVIE&quot; (&quot;MOVIE_ID&quot;, &quot;MOVIE_DURATION&quot;, &quot;MOVIE_TITLE&quot;, &quot;MOVIE_GENRE&quot;, &quot;MOVIE_LANGUAGE&quot;, &quot;MOVIE_RELEASEDATE&quot;, &quot;MOVIE_DATETIME&quot;) VALUES (:MOVIE_ID, :MOVIE_DURATION, :MOVIE_TITLE, :MOVIE_GENRE, :MOVIE_LANGUAGE, :MOVIE_RELEASEDATE, :MOVIE_DATETIME)" 
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" 
        SelectCommand="SELECT &quot;MOVIE_ID&quot;, &quot;MOVIE_DURATION&quot;, &quot;MOVIE_TITLE&quot;, &quot;MOVIE_GENRE&quot;, &quot;MOVIE_LANGUAGE&quot;, &quot;MOVIE_RELEASEDATE&quot;, &quot;MOVIE_DATETIME&quot; FROM &quot;MOVIE&quot; ORDER BY &quot;MOVIE_ID&quot;" 
        UpdateCommand="UPDATE &quot;MOVIE&quot; SET &quot;MOVIE_DURATION&quot; = :MOVIE_DURATION, &quot;MOVIE_TITLE&quot; = :MOVIE_TITLE, &quot;MOVIE_GENRE&quot; = :MOVIE_GENRE, &quot;MOVIE_LANGUAGE&quot; = :MOVIE_LANGUAGE, &quot;MOVIE_RELEASEDATE&quot; = :MOVIE_RELEASEDATE, &quot;MOVIE_DATETIME&quot; = :MOVIE_DATETIME WHERE &quot;MOVIE_ID&quot; = :MOVIE_ID"
        OnInserted="SqlDataSource1_Inserted" OnUpdated="SqlDataSource1_Updated">
        <DeleteParameters>
            <asp:Parameter Name="MOVIE_ID" Type="String" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="MOVIE_ID" Type="String" />
            <asp:Parameter Name="MOVIE_DURATION" Type="Decimal" />
            <asp:Parameter Name="MOVIE_TITLE" Type="String" />
            <asp:Parameter Name="MOVIE_GENRE" Type="String" />
            <asp:Parameter Name="MOVIE_LANGUAGE" Type="String" />
            <asp:Parameter Name="MOVIE_RELEASEDATE" Type="DateTime" />
            <asp:Parameter Name="MOVIE_DATETIME" Type="DateTime" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="MOVIE_DURATION" Type="Decimal" />
            <asp:Parameter Name="MOVIE_TITLE" Type="String" />
            <asp:Parameter Name="MOVIE_GENRE" Type="String" />
            <asp:Parameter Name="MOVIE_LANGUAGE" Type="String" />
            <asp:Parameter Name="MOVIE_RELEASEDATE" Type="DateTime" />
            <asp:Parameter Name="MOVIE_DATETIME" Type="DateTime" />
            <asp:Parameter Name="MOVIE_ID" Type="String" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>
