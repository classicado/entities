using CentralSupplierDatabase.Entities.Logging;
using CentralSupplierDatabase.Framework;
using CentralSupplierDatabase.Models.Base;
using KooBoo.Framework.Data;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Diagnostics;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace CentralSupplierDatabase.Entities
{
    public abstract class EntityBase
    {
        public SqlDataManager sqlManager;

        public Error error { get; set; }
        public SystemProperties systemProperties { get; set; }
        public EntityBaseLog logging { get; set; }

        public EntityBase()
        {
            try
            {
                sqlManager = new SqlDataManager("DBConnection1", null);
                sqlManager.CommandTimeout = int.Parse(ConfigurationManager.AppSettings["SqlCommandTimeout"]);
                error = new Error();
                logging = new EntityBaseLog();
                systemProperties = new SystemProperties();
            }
            catch
            {
                string temp = "";
            }
        }

        public LogAction LogError(string message, Exception exception, string logger)
        {
            LogAction logAction = new LogAction();

            try
            {
                systemProperties = (systemProperties == null) ? new SystemProperties() : systemProperties;
                
                if (systemProperties.IPAddress == null) { systemProperties.IPAddress = ""; }
                if (systemProperties.OperatingSystem == null) { systemProperties.OperatingSystem = ""; }
                if (systemProperties.BrowserType == null) { systemProperties.BrowserType = ""; }
                if (systemProperties.BrowserVersion == null) { systemProperties.BrowserVersion = ""; }
                if (systemProperties.ScreenResulotion == null) { systemProperties.ScreenResulotion = ""; }

                logAction.IPAddress = systemProperties.IPAddress;
                logAction.OperatingSystem = systemProperties.OperatingSystem;
                logAction.BrowserType = systemProperties.BrowserType;
                logAction.BrowserVersion = systemProperties.BrowserVersion;
                logAction.ScreenResulotion = systemProperties.ScreenResulotion;
                logAction.Logger = logger;
                logAction.Level = PublicEnums.EntireXResponseCode.UnexpectedTechnicalError.ToString();
                logAction.Message = message;
                logAction.Exception = exception.ToString();
                logAction.Date = DateTime.Now;
                logAction.CellphoneNumber = logging.CellphoneNumber;
                logAction.Email = logging.Email;
                logAction.ServiceAction = (logging.ServiceAction == null) ? "" : logging.ServiceAction;
                logAction.ViewAction = systemProperties.ViewAction;
                logAction.RequestSupplierIdentificationId = logging.RequestSupplierIdentificationID;
                logAction.MasterSupplierIdentificationId = logging.MasterSupplierIdentificationID;
                logAction.ViewAction = systemProperties.ViewAction;

                AsyncHelpers.RunSync<bool>(() => logAction.Add(PublicEnums.NotificationType.Error));

                error.Message = "Unable to process your request. Should this persists please contact us. Ref: " + logAction.LogId.ToString();
                error.IsError = true;
            }
            catch
            {
                if (EventLog.SourceExists("CSD API Interface"))
                {
                    // Create an EventLog instance and assign its source.
                    EventLog myLog = new EventLog("CSD System Events");
                    myLog.Source = "CSD API Interface";
                    // Write the error entry to the event log.    
                    myLog.WriteEntry("UnexpectedException" + "::" + exception.ToString());
                }
            }

            return logAction;
        }

        public async Task<bool> LogSucessAction(string message, string logger)
        {
            LogAction logAction = new LogAction();

            try
            {
                systemProperties = (systemProperties == null) ? new SystemProperties() : systemProperties;

                error.Message = "";
                error.IsError = false;

                logAction.IPAddress = systemProperties.IPAddress;
                logAction.OperatingSystem = systemProperties.OperatingSystem;
                logAction.BrowserType = systemProperties.BrowserType;
                logAction.BrowserVersion = systemProperties.BrowserVersion;
                logAction.ScreenResulotion = systemProperties.ScreenResulotion;
                logAction.Level = PublicEnums.EntireXResponseCode.Success.ToString();
                logAction.Logger = logger;
                logAction.Message = message;
                logAction.Exception = "";
                logAction.Date = DateTime.Now;
                logAction.CellphoneNumber = logging.CellphoneNumber;
                logAction.Email = logging.Email;
                logAction.ServiceAction = (logging.ServiceAction == null) ? "" : logging.ServiceAction;
                logAction.RequestSupplierIdentificationId = logging.RequestSupplierIdentificationID;
                logAction.MasterSupplierIdentificationId = logging.MasterSupplierIdentificationID;
                logAction.ViewAction = systemProperties.ViewAction ?? "";
                await logAction.Add(PublicEnums.NotificationType.Success);
            }
            catch
            {
                if (EventLog.SourceExists("CSD API Interface"))
                {
                    // Create an EventLog instance and assign its source.
                    EventLog myLog = new EventLog("CSD System Events");
                    myLog.Source = "CSD API Interface";
                    // Write the error entry to the event log.    
                    myLog.WriteEntry("Information" + "::" + message);
                }
            }
            finally
            {
                logAction = null;
            }
            return true;
        }

        public async Task LogWarningAction(string message, string logger)
        {
            LogAction logAction = new LogAction();

            try
            {
                systemProperties = (systemProperties == null) ? new SystemProperties() : systemProperties;
                
                logAction.IPAddress = systemProperties.IPAddress;
                logAction.OperatingSystem = systemProperties.OperatingSystem;
                logAction.BrowserType = systemProperties.BrowserType;
                logAction.BrowserVersion = systemProperties.BrowserVersion;
                logAction.ScreenResulotion = systemProperties.ScreenResulotion;
                logAction.Level = PublicEnums.EntireXResponseCode.SuccessWithWarning.ToString();
                logAction.Logger = logger;
                logAction.Message = message;
                logAction.Date = DateTime.Now;
                logAction.CellphoneNumber = logging.CellphoneNumber;
                logAction.Email = logging.Email;
                logAction.ServiceAction = (logging.ServiceAction == null) ? "" : logging.ServiceAction;
                logAction.RequestSupplierIdentificationId = logging.RequestSupplierIdentificationID;
                logAction.MasterSupplierIdentificationId = logging.MasterSupplierIdentificationID;
                logAction.ViewAction = systemProperties.ViewAction ?? "";
                await logAction.Add(PublicEnums.NotificationType.Warning);

                error.Message = "Unable to process your request. Should this persists please contact us. Ref: " + logAction.LogId.ToString();
                error.IsError = true;
            }
            catch
            {
                if (EventLog.SourceExists("CSD API Interface"))
                {
                    // Create an EventLog instance and assign its source.
                    EventLog myLog = new EventLog("CSD System Events");
                    myLog.Source = "CSD API Interface";
                    // Write the error entry to the event log.    
                    myLog.WriteEntry("BusinessRuleException" + "::" + message);
                }
            }
        }
    }
}