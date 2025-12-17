using System;
using System.Collections.Generic;
using BztStundenplanApp.Models;
using Microsoft.EntityFrameworkCore;

namespace BztStundenplanApp.Data;

public partial class BztStundenplanContext : DbContext
{
    public BztStundenplanContext()
    {
    }

    public BztStundenplanContext(DbContextOptions<BztStundenplanContext> options)
        : base(options)
    {
    }

    public virtual DbSet<Klasse> Klasses { get; set; }

    public virtual DbSet<Lehrer> Lehrers { get; set; }

    public virtual DbSet<Stundenplaneintrag> Stundenplaneintrags { get; set; }

    public virtual DbSet<Zimmer> Zimmers { get; set; }

    protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
#warning To protect potentially sensitive information in your connection string, you should move it out of source code. You can avoid scaffolding the connection string by using the Name= syntax to read it from configuration - see https://go.microsoft.com/fwlink/?linkid=2131148. For more guidance on storing connection strings, see https://go.microsoft.com/fwlink/?LinkId=723263.
        => optionsBuilder.UseSqlServer("Server=localhost\\SQLEXPRESS;Database=BZT_Stundenplan;Trusted_Connection=True;TrustServerCertificate=True;");

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Klasse>(entity =>
        {
            entity.HasKey(e => e.KlasseId).HasName("PK__Klasse__A8588F78FEBE683D");
        });

        modelBuilder.Entity<Lehrer>(entity =>
        {
            entity.HasKey(e => e.LehrerId).HasName("PK__Lehrer__08F2AB70BE2DFF45");
        });

        modelBuilder.Entity<Stundenplaneintrag>(entity =>
        {
            entity.HasKey(e => e.StundenplaneintragId).HasName("PK__Stundenp__55B9440F10341AD8");

            entity.HasOne(d => d.Klasse).WithMany(p => p.Stundenplaneintrags)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Stundenpl__Klass__3F466844");

            entity.HasOne(d => d.Lehrer).WithMany(p => p.Stundenplaneintrags)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Stundenpl__Lehre__403A8C7D");

            entity.HasOne(d => d.Zimmer).WithMany(p => p.Stundenplaneintrags)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Stundenpl__Zimme__412EB0B6");
        });

        modelBuilder.Entity<Zimmer>(entity =>
        {
            entity.HasKey(e => e.ZimmerId).HasName("PK__Zimmer__B86BAF9A9DD45780");
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}
