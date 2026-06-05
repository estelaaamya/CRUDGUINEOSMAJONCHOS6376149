<%@ Page Title="Clientes" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Clientes.aspx.cs" Inherits="CRUDGUINEOSMAJONCHOS6376149.Clientes" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main class="container mt-4">
        <div class="p-4 mb-4 bg-white rounded-3 shadow-sm border text-center">
            <h2 class="fw-bold text-success">SISTEMA DE VENTAS - GUINEOS MAJONCHOS</h2>
            
            <hr />
            <div class="d-flex justify-content-center gap-3">
                <asp:Button ID="btnProductos" runat="server" Text="Tabla: Productos" PostBackUrl="~/Default.aspx" CssClass="btn btn-success" />
                <span class="btn btn-primary disabled">Ver Clientes</span>
                <asp:Button ID="btnVentas" runat="server" Text="Ver Ventas" PostBackUrl="~/Ventas.aspx" CssClass="btn btn-dark" />
            </div>
        </div>

        <asp:SqlDataSource ID="SqlDataSourceClientes" runat="server" 
            ConnectionString="<%$ ConnectionStrings:SistemaMajonchos %>"
            SelectCommand="SELECT * FROM Clientes"
            InsertCommand="INSERT INTO Clientes (Nombre, Telefono) VALUES (@Nombre, @Telefono)"
            UpdateCommand="UPDATE Clientes SET Nombre=@Nombre, Telefono=@Telefono WHERE IdCliente=@IdCliente"
            DeleteCommand="DELETE FROM Clientes WHERE IdCliente=@IdCliente">
            <InsertParameters>
                <asp:Parameter Name="Nombre" Type="String" />
                <asp:Parameter Name="Telefono" Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="Nombre" Type="String" />
                <asp:Parameter Name="Telefono" Type="String" />
                <asp:Parameter Name="IdCliente" Type="Int32" />
            </UpdateParameters>
            <DeleteParameters>
                <asp:Parameter Name="IdCliente" Type="Int32" />
            </DeleteParameters>
        </asp:SqlDataSource>

        <div class="bg-white p-4 shadow-sm rounded border">
            <h4 class="text-primary mb-3 fw-bold">Mantenimiento de Clientes</h4>
            <div class="table-responsive">
                <asp:ListView ID="ListViewClientes" runat="server" DataSourceID="SqlDataSourceClientes" DataKeyNames="IdCliente" InsertItemPosition="LastItem">
                    <LayoutTemplate>
                        <table class="table table-hover table-bordered align-middle">
                            <thead class="table-dark">
                                <tr>
                                    <th>ID</th>
                                    <th>Nombre Completo</th>
                                    <th>Teléfono</th>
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
                            <td><%# Eval("IdCliente") %></td>
                            <td><%# Eval("Nombre") %></td>
                            <td><%# Eval("Telefono") %></td>
                            <td>
                                <asp:Button ID="btnEditar" runat="server" CommandName="Edit" Text="Editar" CssClass="btn btn-warning btn-sm me-1" />
                                <asp:Button ID="btnEliminar" runat="server" CommandName="Delete" Text="Eliminar" CssClass="btn btn-danger btn-sm" OnClientClick="return confirm('¿Desea eliminar este cliente?');" />
                            </td>
                        </tr>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <tr class="table-warning">
                            <td><%# Eval("IdCliente") %></td>
                            <td>
                                <asp:TextBox ID="txtNombreCli" runat="server" Text='<%# Bind("Nombre") %>' CssClass="form-control form-control-sm" />
                            </td>
                            <td>
                                <asp:TextBox ID="txtTelCli" runat="server" Text='<%# Bind("Telefono") %>' CssClass="form-control form-control-sm" />
                            </td>
                            <td>
                                <asp:Button ID="btnActualizar" runat="server" CommandName="Update" Text="Guardar" CssClass="btn btn-success btn-sm me-1" />
                                <asp:Button ID="btnCancelar" runat="server" CommandName="Cancel" Text="Cancelar" CssClass="btn btn-secondary btn-sm" />
                            </td>
                        </tr>
                    </EditItemTemplate>
                    <InsertItemTemplate>
                        <tr class="table-primary">
                            <td><span class="badge bg-primary">Nuevo</span></td>
                            <td>
                                <asp:TextBox ID="txtNombreCliIns" runat="server" Text='<%# Bind("Nombre") %>' CssClass="form-control form-control-sm" placeholder="Nombre" />
                            </td>
                            <td>
                                <asp:TextBox ID="txtTelCliIns" runat="server" Text='<%# Bind("Telefono") %>' CssClass="form-control form-control-sm" placeholder="Teléfono" />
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