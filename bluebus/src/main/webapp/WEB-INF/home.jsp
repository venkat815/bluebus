<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.bluebus.entity.User" %>
<!DOCTYPE html>
<html>
<head>
    <title>BlueBus - Home</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', sans-serif; }

        .navbar {
            background: #1a73e8;
            padding: 14px 0;
            box-shadow: 0 2px 8px rgba(0,0,0,0.15);
        }

        .hero {
            background: linear-gradient(135deg, #1a73e8 0%, #0d47a1 100%);
            color: white;
            padding: 80px 0 60px;
            text-align: center;
        }

        .hero h1 { font-size: 2.8rem; font-weight: 700; margin-bottom: 14px; }
        .hero p  { font-size: 1.2rem; opacity: 0.9; margin-bottom: 28px; }

        .search-btn {
            background: white;
            color: #1a73e8;
            font-weight: 600;
            padding: 12px 48px;
            border-radius: 50px;
            font-size: 1.1rem;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        }
        .search-btn:hover {
            background: #e8f0fe;
            color: #1a73e8;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(0,0,0,0.25);
        }

        .features-section { padding: 60px 0; background: #f8f9fa; }

        .feature-card {
            border-radius: 16px;
            border: none;
            box-shadow: 0 2px 16px rgba(0,0,0,0.08);
            transition: transform 0.25s, box-shadow 0.25s;
            padding: 32px 20px;
            text-align: center;
            background: white;
            height: 100%;
        }
        .feature-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 8px 28px rgba(0,0,0,0.14);
        }
        .feature-icon { font-size: 2.8rem; margin-bottom: 14px; }
        .feature-card h5 { font-weight: 600; margin-bottom: 8px; color: #1a73e8; }
        .feature-card p  { color: #666; font-size: 0.95rem; margin: 0; }

        .stats-section {
            background: #1a73e8;
            color: white;
            padding: 40px 0;
            text-align: center;
        }
        .stat-number { font-size: 2.2rem; font-weight: 700; }
        .stat-label  { font-size: 0.9rem; opacity: 0.85; margin-top: 4px; }

        .footer {
            background: #0d47a1;
            color: rgba(255,255,255,0.7);
            text-align: center;
            padding: 20px;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>

    User u = (User) session.getAttribute("loggedInUser");
    if (u == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;