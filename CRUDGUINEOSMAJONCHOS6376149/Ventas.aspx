<%@ Page Title="Ventas" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Ventas.aspx.cs" Inherits="CRUDGUINEOSMAJONCHOS6376149.Ventas" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main class="container mt-4">
        <div class="p-4 mb-4 bg-white rounded-3 shadow-sm border text-center">
            <h2 class="fw-bold text-success">SISTEMA DE VENTAS - GUINEOS MAJONCHOS</h2>
          
            <hr />
            <div class="d-flex justify-content-center gap-3">
                <asp:Button ID="btnProductos" runat="server" Text="Tabla: Productos" PostBackUrl="~/Default.aspx" CssClass="btn btn-success" />
                <asp:Button ID="btnClientes" runat="server" Text="Ver Clientes" PostBackUrl="~/Clientes.aspx" CssClass="btn btn-primary" />
                <span class="btn btn-dark disabled">Ver Ventas</span>
            </div>
        </div>

        <asp:SqlDataSource ID="SqlDataSourceVentas" runat="server" 
            ConnectionString="<%$ ConnectionStrings:SistemaMajonchos %>"
            SelectCommand="SELECT * FROM Ventas"
            InsertCommand="INSERT INTO Ventas (IdCliente, Cantidad, PrecioUnitario) VALUES (@IdCliente, @Cantidad, @PrecioUnitario)"
            UpdateCommand="UPDATE Ventas SET IdCliente=@IdCliente, Cantidad=@Cantidad, PrecioUnitario=@PrecioUnitario WHERE IdVenta=@IdVenta"
            DeleteCommand="DELETE FROM Ventas WHERE IdVenta=@IdVenta">
            <InsertParameters>
                <asp:Parameter Name="IdCliente" Type="Int32" />
                <asp:Parameter Name="Cantidad" Type="Int32" />
                <asp:Parameter Name="PrecioUnitario" Type="double" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="IdCliente" Type="Int32" />
                <asp:Parameter Name="Cantidad" Type="Int32" />
                <asp:Parameter Name="PrecioUnitario" Type="double" />
                <asp:Parameter Name="IdVenta" Type="Int32" />
            </UpdateParameters>
            <DeleteParameters>
                <asp:Parameter Name="IdVenta" Type="Int32" />
            </DeleteParameters>
        </asp:SqlDataSource>

        <div class="bg-white p-4 shadow-sm rounded border">
            <h4 class="text-dark mb-3 fw-bold">Mantenimiento de Ventas</h4>
            <div class="table-responsive">
                <asp:ListView ID="ListViewVentas" runat="server" DataSourceID="SqlDataSourceVentas" DataKeyNames="IdVenta" InsertItemPosition="LastItem">
                    <LayoutTemplate>
                        <table class="table table-hover table-bordered align-middle">
                            <thead class="table-dark">
                                <tr>
                                    <th>ID Venta</th>
                                    <th>ID Cliente</th>
                                    <th>Cantidad</th>
                                    <th>Precio Unitario ($)</th>
                                    <th style="width: 180px;">Acciones</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr runat="server" id="itemPlaceholder" />
                            </tbody>
                        </table>
                    </LayoutTemplate>
                    <ItemTemplate>
                        <tr>
                            <td><%# Eval("IdVenta") %></td>
                            <td><%# Eval("IdCliente") %></td>
                            <td><%# Eval("Cantidad") %></td>
                            <td>$<%# Eval("PrecioUnitario") %></td>
                            <td>
                                <asp:Button ID="btnEditar" runat="server" CommandName="Edit" Text="Editar" CssClass="btn btn-warning btn-sm me-1" />
                                <asp:Button ID="btnEliminar" runat="server" CommandName="Delete" Text="Eliminar" CssClass="btn btn-danger btn-sm" OnClientClick="return confirm('¿Desea eliminar esta venta?');" />
                            </td>
                        </tr>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <tr class="table-warning">
                            <td><%# Eval("IdVenta") %></td>
                            <td>
                                <asp:TextBox ID="txtIdCli" runat="server" Text='<%# Bind("IdCliente") %>' CssClass="form-control form-control-sm" />
                            </td>
                            <td>
                                <asp:TextBox ID="txtCant" runat="server" Text='<%# Bind("Cantidad") %>' CssClass="form-control form-control-sm" />
                            </td>
                            <td>
                                <asp:TextBox ID="txtPrecio" runat="server" Text='<%# Bind("PrecioUnitario") %>' CssClass="form-control form-control-sm" />
                            </td>
                            <td>
                                <asp:Button ID="btnActualizar" runat="server" CommandName="Update" Text="Guardar" CssClass="btn btn-success btn-sm me-1" />
                                <asp:Button ID="btnCancelar" runat="server" CommandName="Cancel" Text="Cancelar" CssClass="btn btn-secondary btn-sm" />
                            </td>
                        </tr>
                    </EditItemTemplate>
                    <InsertItemTemplate>
                        <tr class="table-info">
                            <td><span class="badge bg-dark">Nueva</span></td>
                            <td>
                                <asp:TextBox ID="txtIdCliIns" runat="server" Text='<%# Bind("IdCliente") %>' CssClass="form-control form-control-sm" placeholder="ID" />
                            </td>
                            <td>
                                <asp:TextBox ID="txtCantIns" runat="server" Text='<%# Bind("Cantidad") %>' CssClass="form-control form-control-sm" placeholder="Cantidad" />
                            </td>
                            <td>
                                <asp:TextBox ID="txtPrecioIns" runat="server" Text='<%# Bind("PrecioUnitario") %>' CssClass="form-control form-control-sm" placeholder="0.00" />
                            </td>
                            <td>
                                <asp:Button ID="btnInsertar" runat="server" CommandName="Insert" Text="Insertar" CssClass="btn btn-primary btn-sm" />
                            </td>
                        </tr>
                    </InsertItemTemplate>
                </asp:ListView>
            </div>
        </div>
    </main>

</asp:Content>