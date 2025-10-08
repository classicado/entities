using System;
using System.Threading.Tasks;
using CentralSupplierDatabase.Models.Base;

namespace CentralSupplierDatabase.Entities
{
    public class LogAction
    {
        #region Properties

        public Int64 LogId { get; set; }
        public DateTime Date { get; set; }
        public string IPAddress { get; set; }
        public string OperatingSystem { get; set; }
        public string BrowserType { get; set; }
        public string BrowserVersion { get; set; }
        public string ScreenResulotion { get; set; }
        public string Thread { get; set; }
        public string Level { get; set; }
        public string Logger { get; set; }
        public string Message { get; set; }
        public string Exception { get; set; }
        public string ViewAction { get; set; }
        public string ServiceAction { get; set; }
        public string SupplierNumber { get; set; }
        public string SupplierRequestNumber { get; set; }
        public string Email { get; set; }
        public string CellphoneNumber { get; set; }
        public int RequestSupplierIdentificationId { get; set; }
        public int MasterSupplierIdentificationId { get; set; }

        #endregion

        #region Methods

        public async Task<bool> Add(PublicEnums.NotificationType notificationType)
        {
            switch (notificationType)
            {
                case PublicEnums.NotificationType.Business:
                    Thread = notificationType.ToString();
                    Level = PublicEnums.EntireXResponseCode.ExpectedTechnicalError.ToString();
                    break;
                case PublicEnums.NotificationType.Denied:
                    Thread = notificationType.ToString();
                    Level = PublicEnums.EntireXResponseCode.ExpectedTechnicalError.ToString();
                    break;
                case PublicEnums.NotificationType.Error:
                    Thread = notificationType.ToString();
                    Level = PublicEnums.EntireXResponseCode.UnexpectedTechnicalError.ToString();
                    break;
                case PublicEnums.NotificationType.Fatal:
                    Thread = notificationType.ToString();
                    Level = PublicEnums.EntireXResponseCode.UnexpectedTechnicalError.ToString();
                    break;
                case PublicEnums.NotificationType.Info:
                    Thread = notificationType.ToString();
                    Level = PublicEnums.EntireXResponseCode.SuccessWithWarning.ToString();
                    break;
                case PublicEnums.NotificationType.Success:
                    Thread = notificationType.ToString();
                    Level = PublicEnums.EntireXResponseCode.Success.ToString();
                    break;
                case PublicEnums.NotificationType.Unexpected:
                    Thread = notificationType.ToString();
                    Level = PublicEnums.EntireXResponseCode.UnexpectedTechnicalError.ToString();
                    break;
                case PublicEnums.NotificationType.Warning:
                    Thread = notificationType.ToString();
                    Level = PublicEnums.EntireXResponseCode.SuccessWithWarning.ToString();
                    break;
                default:
                    break;
            }

            Log log = new Log();
            log.BrowserType = BrowserType;
            log.BrowserVersion = BrowserVersion;
            log.Date = Date;
            log.Exception = Exception;
            log.IPAddress = IPAddress;
            log.Level = Level;
            log.Logger = Logger;
            log.LogId = 0;
            log.Message = Message;
            log.OperatingSystem = OperatingSystem;
            log.ScreenResulotion = ScreenResulotion;
            log.Thread = Thread;
            log.Email = Email;
            log.CellphoneNumber = CellphoneNumber;
            log.ViewAction = ViewAction;
            log.ServiceAction = ServiceAction;
            log.SupplierNumber = SupplierNumber;
            log.SupplierRequestNumber = SupplierRequestNumber;
            log.RequestSupplierIdentificationId = RequestSupplierIdentificationId;
            log.MasterSupplierIdentificationId = MasterSupplierIdentificationId;
            log.AddUpdate();

            LogId = log.LogId;

            return (!log.error.IsError && log.LogId > 0) ? true : false;
        }
        #endregion
    }
}
