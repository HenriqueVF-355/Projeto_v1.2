<%-- 
    Document   : admin1
    Created on : 30 de jun. de 2026, 15:53:25
    Author     : QI
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import ="java.text.SimpleDateFormat,java.util.Date" %>
<!DOCTYPE html>
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device=width, initial=scale=1.0">
    <title></title>
    <style>
        :root {
        --sucess:#16a34a;
        --danger:#dc2626;
        --orange:#ffa500;
        --cinzac:#dcdcdc;
        --azul:#4169e1;
        --cinza:#3c3c3c;
        }
        
        *{
            margin:0;
            padding:0;
            box-sizing: border-box;
            font-family: Segoe UI, sans-serif;
        }
        
        body {
           background: var(--azul);
           display: flex; 
        }
        
        .sidebar{
            width: 250px;
            height: 100vh;
            background: var(--cinza);
            color: white;
            position: fixed;
            left: 0;
            top:0;
        }
        
        .logo img {
            width: 250px;
            height: auto;
        }
        
        .menu{
            list-style: none;
        }
        
        .menu li{
            padding: 15px 20px;
            cursor: pointer;
            transition: .3s;
        }
        
        .menu li:hover{
            background: #374151;
        }
        
        .menu li.active{
              background: #515151;
        }
        
        .user{
            text-decoration: none;
            color:white
        }
          
        .main{
            margin-left: 250px;
            width: calc(100% - 250px);
            padding: 25px;
        }
        
        .header{
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }
        
        header h1{
            color: black;
        }
        
        ul{
            list-style: none;
            padding: 0;
            margin-bottom: 20px; 
        }
        
        button{
            border: solid white;
            background: white;
        }
        
        .S{
            display: block;
            margin-bottom: 10px;
        }
        
        .sair{
            background: white;
            padding: 10px 15px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.8);
        }
        a{
            text-decoration: none;
        }
        
        .cards{
            display: grid;
            grid-template-columns: repeat(auto-fit,minmax(220px,1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .card{
            background: var(--cinzac);
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.8);
        }
        
        .card h3{
            color: black;
            font-size: 14px;
            margin-bottom: 10px;
        }
        
        .card .value{
            font-size: 28px;
            font-weight: bold;
        }
        
        .green{color: var(--sucess)}
        .orange{color: var(--orange)}
        .red{color: red}
        
        .panel{
            background: var(--cinzac);
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 25px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.8);
        }
        
        .panel-title{
            margin-bottom: 15px;
            color: black;
        }
        
        table{
            width: 100%;
            border-collapse: collapse;
        }
        
        th{
            background: var(--orange);
            color: white;
            text-align: left;
            padding: 12px
        }
        
        td{
           padding: 12px;
           border-bottom: 1px solid #e5e7eb;
        }
        
        .concluido{
            color: var(--sucess);
        }
        
        .andamento{
            color: var(--orange);
        }
        
        @media (max-width:768px) {
            .sidebar{
                width: 100%;
                height: auto;
                position: relative;
            }
            .main{
                margin-left: 0;
                width: 100%;
            }
            body{
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="logo"><img src="imgs/viacerta.png"></div>  
        <ul class="menu">
            <li class="active">Reclamações</li>
            <li><a class="user" href="admin2.jsp">Usuários</a></li>
        </ul>
    </div> 
    <div class="main">
        <div class="header">
            <h1> Reclamações </h1>
            <div class="sair"><a href="login.jsp">Sair</a></div>
        </div>
    <div class="cards">
        <div class="card">
            <h3> Total de reclamações </h3>
            <div class="value">187</div>
        </div>
        <div class="card">
            <h3> Em andamento </h3>
            <div class="value green">33</div>
        </div> 
        <div class="card">
            <h3> Reclamações Intermediárias </h3>
            <div class="value orange">26</div>
        </div> 
        <div class="card">
            <h3> Reclamações Críticas </h3>
            <div class="value red">7</div>
        </div>                               
     </div>
    <div class="panel">
        <h2 class="panel-title"> Ultimas Reclamações</h2>
        <table> 
            <thead> 
                <tr>
                    <th> Reclamação </th>
                    <th> Usuário </th>
                    <th> Gravidade </th>
                    <th> Data </th>
                    <th> Situação </th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td> #187</td>
                    <td> Henrique Valim Ferreira </td>
                    <td> Crítica </td>
                    <td> 24/06/2026</td>
                    <td><span class="andamento"> Em Andamento </span></td><!-- comment -->
                </tr>
                <tr>
                    <td> #186</td>
                    <td> Gabriela Almeida de Jesus </td>
                    <td> Intermediária </td>
                    <td> 13/06/2026 </td>
                    <td><span class="andamento"> Em Andamento </span></td><!-- comment -->
                </tr>
                <tr>
                    <td> #185</td>
                    <td> Laura Melchior </td>
                    <td> Normal </td>
                    <td> 09/06/2026</td>
                    <td><span class="concluido"> Concluído </span></td><!-- comment -->
                </tr>
            </tbody>
        </table>
    </div>
    <div class="panel">
        <h2 class="panel-title"> Notas da prefeitura: Concluídos</h2><!-- comment -->
        <table>
            <thead>
                <tr>
                    <th>Codigo</th>
                    <th>Bairro</th>
                    <th>Reclamação</th>
                    <th>Valor Investido</th>
                    <th>Observação</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>R445</td> 
                    <td>Kaiser</td> 
                    <td>#185</td> 
                    <td>R$120,00</td> 
                    <td>Nenhuma</td> 
                </tr>
                <tr>
                    <td>R588</td> 
                    <td>Universitário</td> 
                    <td>#180</td> 
                    <td>R$240,00</td> 
                    <td>Instabilidade instrutural da via</td>    
                </tr>
                 <tr>
                    <td>R548</td> 
                    <td>São Caetano</td> 
                    <td>#176</td> 
                    <td>R$270,00</td> 
                    <td>Risco de infiltração</td>
                 </tr>
                 <tr>
                    <td>R715</td> 
                    <td>Pioneiro</td> 
                    <td>#175</td> 
                    <td>R$360,00</td> 
                    <td>Abatimento do pavimento</td>
                 </tr>
            </tbody>
        </table>
    </div>
        <div class="admin">
            <ul>
                <li class="S">Servidor: <%= request.getServerName()%></li>
                <li class="S">IP: <%= request.getRemoteAddr () %></li>
                <% SimpleDateFormat sdf= new SimpleDateFormat("dd/MM/yyyy"); %>
                <li class="S">Hora atual: <%=java.util.Calendar.getInstance().getTime()%></li>
                <li class="S">Dia: <%= sdf.format(new Date()) %></li>
            </ul>
        </div>
    </div> 
</body>
</html>