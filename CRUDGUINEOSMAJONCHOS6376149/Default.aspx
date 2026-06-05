<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="CRUDGUINEOSMAJONCHOS6376149._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main class="container mt-4">
        <div class="p-4 mb-4 bg-white rounded-3 shadow-sm border text-center">
            <h2 class="fw-bold text-success">SISTEMA DE VENTAS - GUINEOS MAJONCHOS</h2>
            
            <hr />
            <div class="d-flex justify-content-center gap-3">
                <span class="btn btn-success disabled">Tabla: Productos</span>
                <asp:Button ID="btnClientes" runat="server" Text="Ver Clientes" PostBackUrl="~/Clientes.aspx" CssClass="btn btn-primary" />
                <asp:Button ID="btnVentas" runat="server" Text="Ver Ventas" PostBackUrl="~/Ventas.aspx" CssClass="btn btn-dark" />
            </div>
        </div>

        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
            ConnectionString="<%$ ConnectionStrings:SistemaMajonchos %>"
            SelectCommand="SELECT * FROM Productos"
            InsertCommand="INSERT INTO Productos (TipoMajoncho, PrecioUnitario) VALUES (@TipoMajoncho, @PrecioUnitario)"
            UpdateCommand="UPDATE Productos SET TipoMajoncho=@TipoMajoncho, PrecioUnitario=@PrecioUnitario WHERE IdProducto=@IdProducto"
            DeleteCommand="DELETE FROM Productos WHERE IdProducto=@IdProducto">
            <InsertParameters>
                <asp:Parameter Name="TipoMajoncho" Type="String" />
                <asp:Parameter Name="PrecioUnitario" Type="Decimal" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="TipoMajoncho" Type="String" />
                <asp:Parameter Name="PrecioUnitario" Type="Decimal" />
                <asp:Parameter Name="IdProducto" Type="Int32" />
            </UpdateParameters>
            <DeleteParameters>
                <asp:Parameter Name="IdProducto" Type="Int32" />
            </DeleteParameters>
        </asp:SqlDataSource>

        <div class="bg-white p-4 shadow-sm rounded border">
            <h4 class="text-success mb-3 fw-bold">Mantenimiento de Productos</h4>
            <div class="table-responsive">
                <asp:ListView ID="ListView1" runat="server" DataSourceID="SqlDataSource1" DataKeyNames="IdProducto" InsertItemPosition="LastItem">
                    <LayoutTemplate>
                        <table class="table table-hover table-bordered align-middle">
                            <thead class="table-dark">
                                <tr>
                                    <th>ID</th>
                                    <th>Tipo de Majoncho</th>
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
                            <td><%# Eval("IdProducto") %></td>
                            <td><%# Eval("TipoMajoncho") %></td>
                            <td>$<%# Eval("PrecioUnitario") %></td>
                            <td>
                                <asp:Button ID="btnEditar" runat="server" CommandName="Edit" Text="Editar" CssClass="btn btn-warning btn-sm me-1" />
                                <asp:Button ID="btnEliminar" runat="server" CommandName="Delete" Text="Eliminar" CssClass="btn btn-danger btn-sm" OnClientClick="return confirm('¿Desea eliminar este registro?');" />
                            </td>
                        </tr>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <tr class="table-warning">
                            <td><%# Eval("IdProducto") %></td>
                            <td>
                                <asp:TextBox ID="txtTipo" runat="server" Text='<%# Bind("TipoMajoncho") %>' CssClass="form-control form-control-sm" />
                                <asp:RequiredFieldValidator ID="rfvTipo" runat="server" ControlToValidate="txtTipo" ErrorMessage="Requerido" ForeColor="Red" Display="Dynamic" ValidationGroup="EditProd" />
                            </td>
                            <td>
                                <asp:TextBox ID="txtPrecio" runat="server" Text='<%# Bind("PrecioUnitario") %>' CssClass="form-control form-control-sm" />
                                <asp:RequiredFieldValidator ID="rfvPrecio" runat="server" ControlToValidate="txtPrecio" ErrorMessage="Requerido" ForeColor="Red" Display="Dynamic" ValidationGroup="EditProd" />
                                <asp:CompareValidator ID="cvPrecio" runat="server" ControlToValidate="txtPrecio" ErrorMessage="Invalido" Operator="DataTypeCheck" Type="Double" ForeColor="Red" Display="Dynamic" ValidationGroup="EditProd" />
                            </td>
                            <td>
                                <asp:Button ID="btnActualizar" runat="server" CommandName="Update" Text="Guardar" CssClass="btn btn-success btn-sm me-1" ValidationGroup="EditProd" />
                                <asp:Button ID="btnCancelar" runat="server" CommandName="Cancel" Text="Cancelar" CssClass="btn btn-secondary btn-sm" />
                            </td>
                        </tr>
                    </EditItemTemplate>
                    <InsertItemTemplate>
                        <tr class="table-success">
                            <td><span class="badge bg-success">Nuevo</span></td>
                            <td>
                                <asp:TextBox ID="txtTipoIns" runat="server" Text='<%# Bind("TipoMajoncho") %>' CssClass="form-control form-control-sm" placeholder="Nombre o Tipo" />
                                <asp:RequiredFieldValidator ID="rfvTipoIns" runat="server" ControlToValidate="txtTipoIns" ErrorMessage="Requerido" ForeColor="Red" Display="Dynamic" ValidationGroup="InsProd" />
                            </td>
                            <td>
                                <asp:TextBox ID="txtPrecioIns" runat="server" Text='<%# Bind("PrecioUnitario") %>' CssClass="form-control form-control-sm" placeholder="0.00" />
                                <asp:RequiredFieldValidator ID="rfvPrecioIns" runat="server" ControlToValidate="txtPrecioIns" ErrorMessage="Requerido" ForeColor="Red" Display="Dynamic" ValidationGroup="InsProd" />
                                <asp:CompareValidator ID="cvPrecioIns" runat="server" ControlToValidate="txtPrecioIns" ErrorMessage="Invalido" Operator="DataTypeCheck" Type="Double" ForeColor="Red" Display="Dynamic" ValidationGroup="InsProd" />
                            </td>
                            <td>
                                <asp:Button ID="btnInsertar" runat="server" CommandName="Insert" Text="Insertar" CssClass="btn btn-primary btn-sm" ValidationGroup="InsProd" />
                            </td>
                        </tr>
                    </InsertItemTemplate>
                </asp:ListView>
            </div>
        </div>
    </main>

</asp:Content>