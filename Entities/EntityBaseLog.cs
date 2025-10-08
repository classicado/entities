using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities
{
    public class EntityBaseLog
    {
        public int RequestSupplierIdentificationID { get; set; }
        public int MasterSupplierIdentificationID { get; set; }
        public string ServiceAction { get; set; }
        public string Email { get; set; }
        public string CellphoneNumber { get; set; }
    }
}
