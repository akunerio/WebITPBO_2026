<%@page import="java.util.ArrayList"%>
<%@page import="models.Product"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>${title} DINAMIS</title>
    </head>
    <body>
        <h3>${title} DINAMIS</h3>
        <a href="product?action=add" style="background-color: #000000; color: #ffffff; padding: 2px 3px 2px 3px;">TAMBAH PRODUK</a>
        <table border="1" style="margin-top:10px;">
            <tr>
                <th>No</th>
                <th>Nama</th>
                <th>Harga</th>
                <th colspan="2">Action</th>
            </tr>
            <%
                ArrayList<Product> prods = (ArrayList<Product>)request.getAttribute("list");
                int i = 1;
                for (Product p : prods) {
            %>
            <tr>
                <td><%= i++ %></td>
                <td><%= p.getName() %></td>
                <td><%= p.getPrice() %></td>
                <td><a href="product?action=edit&id=<%= p.getId() %>">Edit</a></td>
                <td>
                    <form id="myForm" method="post" action="product?action=del&id=<%= p.getId() %>">
                        <button type="submit">Hapus</button>
                    </form>
                </td>
            </tr>
            <% } %>
        </table>
        
        <%
            ArrayList<ArrayList<Object>> prodsnew = (ArrayList<ArrayList<Object>>)request.getAttribute("list_custom");
            ArrayList<Object> pnew = prodsnew.get(0);
        %>
        <h2>Jumlah produk : <%= pnew.get(0) %></h2>
        <h2>Rata-rata harga : <%= String.format("%.1f", pnew.get(1)) %></h2>
        
        
            <script>
            const form = document.getElementById("myForm");

            form.addEventListener("submit", function (event) {
              const yakin = confirm("Apakah Anda yakin ingin menghapus data ini?");

              if (!yakin) {
                // Mencegah form terkirim jika pengguna klik "Cancel"
                event.preventDefault();
              }
            });
          </script>

    </body>
    
    
</html>