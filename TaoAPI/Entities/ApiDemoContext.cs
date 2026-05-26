using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore;

namespace TaoAPI.Entities;

public partial class ApiDemoContext : DbContext
{
    public ApiDemoContext()
    {
    }

    public ApiDemoContext(DbContextOptions<ApiDemoContext> options)
        : base(options)
    {
    }

    public virtual DbSet<TblLoaiSp> TblLoaiSps { get; set; }

    public virtual DbSet<TblSanPham> TblSanPhams { get; set; }

    public virtual DbSet<TblDienThoai> TblDienThoais { get; set; }

    public virtual DbSet<TblChuyenNganh> TblChuyenNganhs { get; set; }

    public virtual DbSet<TblHoaDon> TblHoaDons { get; set; }

    public virtual DbSet<TblHoaDonChiTiet> TblHoaDonChiTiets { get; set; }

    protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
#warning To protect potentially sensitive information in your connection string, you should move it out of source code. You can avoid scaffolding the connection string by using the Name= syntax to read it from configuration - see https://go.microsoft.com/fwlink/?linkid=2131148. For more guidance on storing connection strings, see https://go.microsoft.com/fwlink/?LinkId=723263.
        => optionsBuilder.UseSqlServer("Data Source=DESKTOP-P9O2GT5\\SQLEXPRESS;Initial Catalog=ApiDemo;Integrated Security=True;TrustServerCertificate=True");

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<TblLoaiSp>(entity =>
        {
            entity.HasKey(e => e.MaLoai).HasName("PK__tblLoaiS__730A5759AE9000CB");

            entity.ToTable("tblLoaiSP");

            entity.Property(e => e.TenLoai).HasMaxLength(100);
        });

        modelBuilder.Entity<TblSanPham>(entity =>
        {
            entity.HasKey(e => e.MaSp).HasName("PK__tblSanPh__2725081C62838516");

            entity.ToTable("tblSanPham");

            entity.Property(e => e.MaSp).HasColumnName("MaSP");
            entity.Property(e => e.TenSp)
                .HasMaxLength(150)
                .HasColumnName("TenSP");

            entity.HasOne(d => d.MaLoaiNavigation).WithMany(p => p.TblSanPhams)
                .HasForeignKey(d => d.MaLoai)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_tblSanPham_tblLoaiSP");
        });

        modelBuilder.Entity<TblDienThoai>(entity =>
        {
            entity.HasKey(e => e.MaDt);

            entity.ToTable("tblDienThoai");

            entity.Property(e => e.MaDt).HasColumnName("MaDT");
            entity.Property(e => e.TenDt)
                .HasMaxLength(150)
                .HasColumnName("TenDT");
            entity.Property(e => e.Gia);
            entity.Property(e => e.Anh).HasMaxLength(500);
            entity.Property(e => e.MoTa);
        });

        modelBuilder.Entity<TblChuyenNganh>(entity =>
        {
            entity.HasKey(e => e.MaCN);

            entity.ToTable("tblChuyenNganh");

            entity.Property(e => e.TenCN).HasMaxLength(200);
            entity.Property(e => e.MoTa).HasMaxLength(500);
        });

        modelBuilder.Entity<TblHoaDon>(entity =>
        {
            entity.HasKey(e => e.MaHd);

            entity.ToTable("tblHoaDon");

            entity.Property(e => e.MaHd).HasColumnName("MaHD");
            entity.Property(e => e.NgayTao).HasColumnType("datetime");
            entity.Property(e => e.TongTien).HasColumnType("decimal(18,2)");
        });

        modelBuilder.Entity<TblHoaDonChiTiet>(entity =>
        {
            entity.HasKey(e => e.MaHdCt);

            entity.ToTable("tblHoaDonChiTiet");

            entity.Property(e => e.MaHdCt).HasColumnName("MaHDCT");
            entity.Property(e => e.MaHd).HasColumnName("MaHD");
            entity.Property(e => e.MaDt).HasColumnName("MaDT");
            entity.Property(e => e.DonGia).HasColumnType("decimal(18,2)");

            entity.HasOne(d => d.MaHdNavigation).WithMany(p => p.TblHoaDonChiTiets)
                .HasForeignKey(d => d.MaHd)
                .OnDelete(DeleteBehavior.Cascade);

            entity.HasOne(d => d.MaDtNavigation).WithMany()
                .HasForeignKey(d => d.MaDt)
                .OnDelete(DeleteBehavior.Restrict);
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}
