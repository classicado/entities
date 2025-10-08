
namespace CentralSupplierDatabase.Entities.Logging
{
    /// <summary>
    /// Enumerator for lookup operators
    /// </summary>
    /// <remarks>
    /// <para>Change History:</para>
    /// <list type="table">
    /// <listheader><term>Name</term><term>Date</term><term>Version</term><term>Request Number</term><term>Change Description</term></listheader>
    /// <item><term>JF vd Wateren</term><term>05/11/2014</term><term>1.0.0.0</term><term>1465889</term><term><para>Created</para></term></item>
    /// </list>
    /// </remarks>
    public enum LookupOperator
    {
        /// <summary>
        /// Less than
        /// </summary>
        LessThan,
        /// <summary>
        /// Less than or equal
        /// </summary>
        LessThanOrEqual,
        /// <summary>
        /// Equal
        /// </summary>
        Equal,
        /// <summary>
        /// Not equal
        /// </summary>
        NotEqual,
        /// <summary>
        /// Greater than or equal
        /// </summary>
        GreaterOrEqual,
        /// <summary>
        /// Greater than
        /// </summary>
        GreaterThan,
        /// <summary>
        /// Starts with
        /// </summary>
        StartsWith,
        /// <summary>
        /// Ends with
        /// </summary>
        EndsWith,
        /// <summary>
        /// Contains
        /// </summary>
        Contains
    }

    /// <summary>
    /// Enumerator type class for the request mainframe actions
    /// </summary>
    /// <remarks>
    /// <para>Change History:</para>
    /// <list type="table">
    /// <listheader><term>Name</term><term>Date</term><term>Version</term><term>Request Number</term><term>Change Description</term></listheader>
    /// <item><term>JF vd Wateren</term><term>05/11/2014</term><term>1.0.0.0</term><term>1465889</term><term><para>Created</para></term></item>
    /// </list>
    /// </remarks>
    public static class RequesterActions
    {
        #region Properties
        /// <summary>
        /// Action add
        /// </summary>
        public static string Add { get { return "A"; } }
        /// <summary>
        /// Action modify
        /// </summary>
        public static string Modify { get { return "M"; } }
        /// <summary>
        /// Action purge
        /// </summary>
        public static string Purge { get { return "P"; } }
        /// <summary>
        /// Action receive
        /// </summary>
        public static string ReceiveRecall { get { return "R"; } }
        /// <summary>
        /// Action authorize
        /// </summary>
        public static string Authorize { get { return "U"; } }
        /// <summary>
        /// Action reverse
        /// </summary>
        public static string Reverse { get { return "V"; } }
        /// <summary>
        /// Action copy
        /// </summary>
        public static string Copy { get { return "Y"; } }
        /// <summary>
        /// Action approve
        /// </summary>
        public static string Approve { get { return "Z"; } }
        /// <summary>
        /// Action display
        /// </summary>
        public static string Display { get { return "D"; } }
        #endregion
    }
}
