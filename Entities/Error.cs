using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities
{
    public class Error
    {
        #region Properties

        public string Message { get; set; }
        public bool IsError { get; set; }

        #endregion
    }
}
