/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.sql.Date;

public class RevenueItem {

    private Date ngay;
    private int soDonHang;
    private double doanhThu;

    public RevenueItem() {
    }

    public RevenueItem(Date ngay, int soDonHang, double doanhThu) {
        this.ngay = ngay;
        this.soDonHang = soDonHang;
        this.doanhThu = doanhThu;
    }

    // Getters and Setters
    public Date getNgay() {
        return ngay;
    }

    public void setNgay(Date ngay) {
        this.ngay = ngay;
    }

    public int getSoDonHang() {
        return soDonHang;
    }

    public void setSoDonHang(int soDonHang) {
        this.soDonHang = soDonHang;
    }

    public double getDoanhThu() {
        return doanhThu;
    }

    public void setDoanhThu(double doanhThu) {
        this.doanhThu = doanhThu;
    }
}
