using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using Microsoft.EntityFrameworkCore;

namespace BztStundenplanApp.Models;

[Table("Zimmer")]
[Index("Bezeichnung", Name = "UQ__Zimmer__8FB64A0AB3B745F7", IsUnique = true)]
public partial class Zimmer
{
    [Key]
    public int ZimmerId { get; set; }

    [StringLength(50)]
    public string Bezeichnung { get; set; } = null!;

    [InverseProperty("Zimmer")]
    public virtual ICollection<Stundenplaneintrag> Stundenplaneintrags { get; set; } = new List<Stundenplaneintrag>();
}
