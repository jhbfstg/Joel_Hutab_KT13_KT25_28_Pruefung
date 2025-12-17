using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using Microsoft.EntityFrameworkCore;

namespace BztStundenplanApp.Models;

[Table("Klasse")]
[Index("Code", Name = "UQ__Klasse__A25C5AA7AACBE997", IsUnique = true)]
public partial class Klasse
{
    [Key]
    public int KlasseId { get; set; }

    [StringLength(20)]
    public string Code { get; set; } = null!;

    [InverseProperty("Klasse")]
    public virtual ICollection<Stundenplaneintrag> Stundenplaneintrags { get; set; } = new List<Stundenplaneintrag>();
}
