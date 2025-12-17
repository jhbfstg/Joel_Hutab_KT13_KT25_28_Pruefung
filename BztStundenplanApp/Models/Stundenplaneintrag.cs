using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using Microsoft.EntityFrameworkCore;

namespace BztStundenplanApp.Models;

[Table("Stundenplaneintrag")]
public partial class Stundenplaneintrag
{
    [Key]
    public int StundenplaneintragId { get; set; }

    public int KlasseId { get; set; }

    public int LehrerId { get; set; }

    public int ZimmerId { get; set; }

    public DateOnly Datum { get; set; }

    public TimeOnly Uhrzeit { get; set; }

    [StringLength(500)]
    public string? Aufgabenstellung { get; set; }

    [ForeignKey("KlasseId")]
    [InverseProperty("Stundenplaneintrags")]
    public virtual Klasse Klasse { get; set; } = null!;

    [ForeignKey("LehrerId")]
    [InverseProperty("Stundenplaneintrags")]
    public virtual Lehrer Lehrer { get; set; } = null!;

    [ForeignKey("ZimmerId")]
    [InverseProperty("Stundenplaneintrags")]
    public virtual Zimmer Zimmer { get; set; } = null!;
}
