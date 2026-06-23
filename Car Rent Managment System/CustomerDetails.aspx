<form id="form1" runat="server">
    <div style="text-align: center;">
        <h1>Customer Details</h1>
         <asp:Button ID="btnBack" runat="server" Text="Back" OnClick="btnBack_Click" CssClass="btn btn-secondary" />

        <div style="display: inline-block; text-align: left;">
            <asp:GridView ID="GridView1" runat="server" 
                DataSourceID="SqlDataSource1" 
                AutoGenerateColumns="False" 
                DataKeyNames="UserID" 
                BackColor="White" 
                BorderColor="#336666" 
                BorderStyle="Double" 
                BorderWidth="3px" 
                CellPadding="4" 
                GridLines="Horizontal">
                <Columns>
                    <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ShowSelectButton="True" />
                    <asp:BoundField DataField="UserID" HeaderText="UserID" InsertVisible="False" ReadOnly="True" SortExpression="UserID" />
                    <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
                    <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
                    <asp:BoundField DataField="Mobile" HeaderText="Mobile" SortExpression="Mobile" />
                    <asp:BoundField DataField="Password" HeaderText="Password" SortExpression="Password" />
                    <asp:BoundField DataField="Role" HeaderText="Role" SortExpression="Role" />
                </Columns>
                <FooterStyle BackColor="White" ForeColor="#333333" />
                <HeaderStyle BackColor="#336666" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#336666" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="White" ForeColor="#333333" />
                <SelectedRowStyle BackColor="#339966" Font-Bold="True" ForeColor="White" />
                <SortedAscendingCellStyle BackColor="#F7F7F7" />
                <SortedAscendingHeaderStyle BackColor="#487575" />
                <SortedDescendingCellStyle BackColor="#E5E5E5" />
                <SortedDescendingHeaderStyle BackColor="#275353" />
            </asp:GridView>
        </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
    ConnectionString="<%$ ConnectionStrings:CarRentDB %>"
    DeleteCommand="DELETE FROM [Users] WHERE [UserID] = @UserID"
    InsertCommand="INSERT INTO [Users] ([Name], [Email], [Mobile], [Password], [Role]) VALUES (@Name, @Email, @Mobile, @Password, @Role)"
    ProviderName="<%$ ConnectionStrings:CarRentDB.ProviderName %>"
    SelectCommand="SELECT * FROM [Users]"
    UpdateCommand="UPDATE [Users] SET [Name] = @Name, [Email] = @Email, [Mobile] = @Mobile, [Password] = @Password, [Role] = @Role WHERE [UserID] = @UserID">
    <DeleteParameters>
        <asp:Parameter Name="UserID" Type="Int32" />
    </DeleteParameters>
    <InsertParameters>
        <asp:Parameter Name="Name" Type="String" />
        <asp:Parameter Name="Email" Type="String" />
        <asp:Parameter Name="Mobile" Type="String" />
        <asp:Parameter Name="Password" Type="String" />
        <asp:Parameter Name="Role" Type="String" />
    </InsertParameters>
    <UpdateParameters>
        <asp:Parameter Name="Name" Type="String" />
        <asp:Parameter Name="Email" Type="String" />
        <asp:Parameter Name="Mobile" Type="String" />
        <asp:Parameter Name="Password" Type="String" />
        <asp:Parameter Name="Role" Type="String" />
        <asp:Parameter Name="UserID" Type="Int32" />
    </UpdateParameters>
</asp:SqlDataSource>

    </div>
</form>
