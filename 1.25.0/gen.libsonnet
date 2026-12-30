{
  creds: {
    // Docker registry password
    //
    // Default: `""`
    withDockerPassword(dockerPassword): { creds+: { dockerPassword: dockerPassword } },
    // Docker registry username
    //
    // Default: `""`
    withDockerUsername(dockerUsername): { creds+: { dockerUsername: dockerUsername } },
  },
  // Database configuration
  db: {
    // Database name
    //
    // Default: `"hub"`
    withDatabase(database): { db+: { database: database } },
    // Database host
    //
    // Default: `""`
    withHost(host): { db+: { host: host } },
    // Database password
    //
    // Default: `"postgres"`
    withPassword(password): { db+: { password: password } },
    // Database port
    //
    // Default: `"5432"`
    withPort(port): { db+: { port: port } },
    // Database SSL mode: Sets SSL mode if supported by db client
    //
    // Default: `"prefer"`
    withSslmode(sslmode): { db+: { sslmode: sslmode } },
    // Database user
    //
    // Default: `"postgres"`
    withUser(user): { db+: { user: user } },
  },
  // Database migrator configuration
  dbMigrator: {
    job: {
      // DB migrator container security context
      containerSecurityContext: {
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        capabilities: {
          // Transforms each element using the function f.
          mapAdd(f): { dbMigrator+: { job+: { containerSecurityContext+: { capabilities+: { add: std.map(f, super.add) } } } } },
          // Transforms each element using the function f.
          mapDrop(f): { dbMigrator+: { job+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          // Added capabilities
          withAdd(add): { dbMigrator+: { job+: { containerSecurityContext+: { capabilities+: { add: if std.isArray(v=add) then add else [add] } } } } },
          // Added capabilities
          //
          // **Note:** This function appends passed data to existing values
          withAddMixin(add): { dbMigrator+: { job+: { containerSecurityContext+: { capabilities+: { add+: if std.isArray(v=add) then add else [add] } } } } },
          // Removed capabilities
          withDrop(drop): { dbMigrator+: { job+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // Removed capabilities
          //
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { dbMigrator+: { job+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        seLinuxOptions: {
          // Level is SELinux level label that applies to the container.
          withLevel(level): { dbMigrator+: { job+: { containerSecurityContext+: { seLinuxOptions+: { level: level } } } } },
          // Role is a SELinux role label that applies to the container.
          withRole(role): { dbMigrator+: { job+: { containerSecurityContext+: { seLinuxOptions+: { role: role } } } } },
          // Type is a SELinux type label that applies to the container.
          withType(type): { dbMigrator+: { job+: { containerSecurityContext+: { seLinuxOptions+: { type: type } } } } },
          // User is a SELinux user label that applies to the container.
          withUser(user): { dbMigrator+: { job+: { containerSecurityContext+: { seLinuxOptions+: { user: user } } } } },
        },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        seccompProfile: {
          // localhostProfile indicates a profile defined in a file on the node should be used. The profile must be preconfigured on the node to work. Must be a descending path, relative to the kubelet's configured seccomp profile location. Must only be set if type is "Localhost".
          withLocalhostProfile(localhostProfile): { dbMigrator+: { job+: { containerSecurityContext+: { seccompProfile+: { localhostProfile: localhostProfile } } } } },
          // type indicates which kind of seccomp profile will be applied. Valid options are:
          //
          // Localhost - a profile defined in a file on the node should be used. RuntimeDefault - the container runtime default profile should be used. Unconfined - no profile should be applied.
          withType(type): { dbMigrator+: { job+: { containerSecurityContext+: { seccompProfile+: { type: type } } } } },
        },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        windowsOptions: {
          // GMSACredentialSpec is where the GMSA admission webhook (https://github.com/kubernetes-sigs/windows-gmsa) inlines the contents of the GMSA credential spec named by the GMSACredentialSpecName field.
          withGmsaCredentialSpec(gmsaCredentialSpec): { dbMigrator+: { job+: { containerSecurityContext+: { windowsOptions+: { gmsaCredentialSpec: gmsaCredentialSpec } } } } },
          // GMSACredentialSpecName is the name of the GMSA credential spec to use.
          withGmsaCredentialSpecName(gmsaCredentialSpecName): { dbMigrator+: { job+: { containerSecurityContext+: { windowsOptions+: { gmsaCredentialSpecName: gmsaCredentialSpecName } } } } },
          // The UserName in Windows to run the entrypoint of the container process. Defaults to the user specified in image metadata if unspecified. May also be set in PodSecurityContext. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
          withRunAsUserName(runAsUserName): { dbMigrator+: { job+: { containerSecurityContext+: { windowsOptions+: { runAsUserName: runAsUserName } } } } },
        },
        // AllowPrivilegeEscalation controls whether a process can gain more privileges than its parent process. This bool directly controls if the no_new_privs flag will be set on the container process. AllowPrivilegeEscalation is true always when the container is: 1) run as Privileged 2) has CAP_SYS_ADMIN
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { dbMigrator+: { job+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        withCapabilities(capabilities): { dbMigrator+: { job+: { containerSecurityContext+: { capabilities: capabilities } } } },
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        //
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { dbMigrator+: { job+: { containerSecurityContext+: { capabilities+: capabilities } } } },
        // Run container in privileged mode. Processes in privileged containers are essentially equivalent to root on the host. Defaults to false.
        withPrivileged(privileged): { dbMigrator+: { job+: { containerSecurityContext+: { privileged: privileged } } } },
        // procMount denotes the type of proc mount to use for the containers. The default is DefaultProcMount which uses the container runtime defaults for readonly paths and masked paths. This requires the ProcMountType feature flag to be enabled.
        withProcMount(procMount): { dbMigrator+: { job+: { containerSecurityContext+: { procMount: procMount } } } },
        // Whether this container has a read-only root filesystem. Default is false.
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { dbMigrator+: { job+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
        // The GID to run the entrypoint of the container process. Uses runtime default if unset. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsGroup(runAsGroup): { dbMigrator+: { job+: { containerSecurityContext+: { runAsGroup: runAsGroup } } } },
        // Indicates that the container must run as a non-root user. If true, the Kubelet will validate the image at runtime to ensure that it does not run as UID 0 (root) and fail to start the container if it does. If unset or false, no such validation will be performed. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsNonRoot(runAsNonRoot): { dbMigrator+: { job+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } } },
        // The UID to run the entrypoint of the container process. Defaults to user specified in image metadata if unspecified. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsUser(runAsUser): { dbMigrator+: { job+: { containerSecurityContext+: { runAsUser: runAsUser } } } },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withSeLinuxOptions(seLinuxOptions): { dbMigrator+: { job+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } } },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        //
        // **Note:** This function merges passed data with existing values
        withSeLinuxOptionsMixin(seLinuxOptions): { dbMigrator+: { job+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } } },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        withSeccompProfile(seccompProfile): { dbMigrator+: { job+: { containerSecurityContext+: { seccompProfile: seccompProfile } } } },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        //
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { dbMigrator+: { job+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } } },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withWindowsOptions(windowsOptions): { dbMigrator+: { job+: { containerSecurityContext+: { windowsOptions: windowsOptions } } } },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        //
        // **Note:** This function merges passed data with existing values
        withWindowsOptionsMixin(windowsOptions): { dbMigrator+: { job+: { containerSecurityContext+: { windowsOptions+: windowsOptions } } } },
      },
      image: {
        // Database migrator image repository (without the tag)
        //
        // Default: `"artifacthub/db-migrator"`
        withRepository(repository): { dbMigrator+: { job+: { image+: { repository: repository } } } },
      },
      // Transforms each element using the function f.
      mapExtraEnvVars(f): { dbMigrator+: { job+: { extraEnvVars: std.map(f, super.extraEnvVars) } } },
      // Transforms each element using the function f.
      mapExtraVolumeMounts(f): { dbMigrator+: { job+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } } },
      // Transforms each element using the function f.
      mapExtraVolumes(f): { dbMigrator+: { job+: { extraVolumes: std.map(f, super.extraVolumes) } } },
      // DB migrator pod resource requirements
      resources: {
        // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
        withLimits(limits): { dbMigrator+: { job+: { resources+: { limits: limits } } } },
        // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
        //
        // **Note:** This function merges passed data with existing values
        withLimitsMixin(limits): { dbMigrator+: { job+: { resources+: { limits+: limits } } } },
        // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
        withRequests(requests): { dbMigrator+: { job+: { resources+: { requests: requests } } } },
        // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
        //
        // **Note:** This function merges passed data with existing values
        withRequestsMixin(requests): { dbMigrator+: { job+: { resources+: { requests+: requests } } } },
      },
      // DB migrator pod security context
      securityContext: {
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        capabilities: {
          // Transforms each element using the function f.
          mapAdd(f): { dbMigrator+: { job+: { securityContext+: { capabilities+: { add: std.map(f, super.add) } } } } },
          // Transforms each element using the function f.
          mapDrop(f): { dbMigrator+: { job+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          // Added capabilities
          withAdd(add): { dbMigrator+: { job+: { securityContext+: { capabilities+: { add: if std.isArray(v=add) then add else [add] } } } } },
          // Added capabilities
          //
          // **Note:** This function appends passed data to existing values
          withAddMixin(add): { dbMigrator+: { job+: { securityContext+: { capabilities+: { add+: if std.isArray(v=add) then add else [add] } } } } },
          // Removed capabilities
          withDrop(drop): { dbMigrator+: { job+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // Removed capabilities
          //
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { dbMigrator+: { job+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        seLinuxOptions: {
          // Level is SELinux level label that applies to the container.
          withLevel(level): { dbMigrator+: { job+: { securityContext+: { seLinuxOptions+: { level: level } } } } },
          // Role is a SELinux role label that applies to the container.
          withRole(role): { dbMigrator+: { job+: { securityContext+: { seLinuxOptions+: { role: role } } } } },
          // Type is a SELinux type label that applies to the container.
          withType(type): { dbMigrator+: { job+: { securityContext+: { seLinuxOptions+: { type: type } } } } },
          // User is a SELinux user label that applies to the container.
          withUser(user): { dbMigrator+: { job+: { securityContext+: { seLinuxOptions+: { user: user } } } } },
        },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        seccompProfile: {
          // localhostProfile indicates a profile defined in a file on the node should be used. The profile must be preconfigured on the node to work. Must be a descending path, relative to the kubelet's configured seccomp profile location. Must only be set if type is "Localhost".
          withLocalhostProfile(localhostProfile): { dbMigrator+: { job+: { securityContext+: { seccompProfile+: { localhostProfile: localhostProfile } } } } },
          // type indicates which kind of seccomp profile will be applied. Valid options are:
          //
          // Localhost - a profile defined in a file on the node should be used. RuntimeDefault - the container runtime default profile should be used. Unconfined - no profile should be applied.
          withType(type): { dbMigrator+: { job+: { securityContext+: { seccompProfile+: { type: type } } } } },
        },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        windowsOptions: {
          // GMSACredentialSpec is where the GMSA admission webhook (https://github.com/kubernetes-sigs/windows-gmsa) inlines the contents of the GMSA credential spec named by the GMSACredentialSpecName field.
          withGmsaCredentialSpec(gmsaCredentialSpec): { dbMigrator+: { job+: { securityContext+: { windowsOptions+: { gmsaCredentialSpec: gmsaCredentialSpec } } } } },
          // GMSACredentialSpecName is the name of the GMSA credential spec to use.
          withGmsaCredentialSpecName(gmsaCredentialSpecName): { dbMigrator+: { job+: { securityContext+: { windowsOptions+: { gmsaCredentialSpecName: gmsaCredentialSpecName } } } } },
          // The UserName in Windows to run the entrypoint of the container process. Defaults to the user specified in image metadata if unspecified. May also be set in PodSecurityContext. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
          withRunAsUserName(runAsUserName): { dbMigrator+: { job+: { securityContext+: { windowsOptions+: { runAsUserName: runAsUserName } } } } },
        },
        // AllowPrivilegeEscalation controls whether a process can gain more privileges than its parent process. This bool directly controls if the no_new_privs flag will be set on the container process. AllowPrivilegeEscalation is true always when the container is: 1) run as Privileged 2) has CAP_SYS_ADMIN
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { dbMigrator+: { job+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        withCapabilities(capabilities): { dbMigrator+: { job+: { securityContext+: { capabilities: capabilities } } } },
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        //
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { dbMigrator+: { job+: { securityContext+: { capabilities+: capabilities } } } },
        // Run container in privileged mode. Processes in privileged containers are essentially equivalent to root on the host. Defaults to false.
        withPrivileged(privileged): { dbMigrator+: { job+: { securityContext+: { privileged: privileged } } } },
        // procMount denotes the type of proc mount to use for the containers. The default is DefaultProcMount which uses the container runtime defaults for readonly paths and masked paths. This requires the ProcMountType feature flag to be enabled.
        withProcMount(procMount): { dbMigrator+: { job+: { securityContext+: { procMount: procMount } } } },
        // Whether this container has a read-only root filesystem. Default is false.
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { dbMigrator+: { job+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
        // The GID to run the entrypoint of the container process. Uses runtime default if unset. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsGroup(runAsGroup): { dbMigrator+: { job+: { securityContext+: { runAsGroup: runAsGroup } } } },
        // Indicates that the container must run as a non-root user. If true, the Kubelet will validate the image at runtime to ensure that it does not run as UID 0 (root) and fail to start the container if it does. If unset or false, no such validation will be performed. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsNonRoot(runAsNonRoot): { dbMigrator+: { job+: { securityContext+: { runAsNonRoot: runAsNonRoot } } } },
        // The UID to run the entrypoint of the container process. Defaults to user specified in image metadata if unspecified. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsUser(runAsUser): { dbMigrator+: { job+: { securityContext+: { runAsUser: runAsUser } } } },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withSeLinuxOptions(seLinuxOptions): { dbMigrator+: { job+: { securityContext+: { seLinuxOptions: seLinuxOptions } } } },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        //
        // **Note:** This function merges passed data with existing values
        withSeLinuxOptionsMixin(seLinuxOptions): { dbMigrator+: { job+: { securityContext+: { seLinuxOptions+: seLinuxOptions } } } },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        withSeccompProfile(seccompProfile): { dbMigrator+: { job+: { securityContext+: { seccompProfile: seccompProfile } } } },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        //
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { dbMigrator+: { job+: { securityContext+: { seccompProfile+: seccompProfile } } } },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withWindowsOptions(windowsOptions): { dbMigrator+: { job+: { securityContext+: { windowsOptions: windowsOptions } } } },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        //
        // **Note:** This function merges passed data with existing values
        withWindowsOptionsMixin(windowsOptions): { dbMigrator+: { job+: { securityContext+: { windowsOptions+: windowsOptions } } } },
      },
      // Automount service account token
      //
      // Default: `true`
      withAutomountServiceAccountToken(automountServiceAccountToken): { dbMigrator+: { job+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // DB migrator container security context
      //
      // Default: `{}`
      withContainerSecurityContext(containerSecurityContext): { dbMigrator+: { job+: { containerSecurityContext: containerSecurityContext } } },
      // DB migrator container security context
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withContainerSecurityContextMixin(containerSecurityContext): { dbMigrator+: { job+: { containerSecurityContext+: containerSecurityContext } } },
      // Extra environment variables: Optionally specify extra list of additional environment variables for the db-migrator container
      //
      // Default: `"[]"`
      withExtraEnvVars(extraEnvVars): { dbMigrator+: { job+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } } },
      // Extra environment variables: Optionally specify extra list of additional environment variables for the db-migrator container
      //
      // Default: `"[]"`
      //
      // **Note:** This function appends passed data to existing values
      withExtraEnvVarsMixin(extraEnvVars): { dbMigrator+: { job+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } } },
      // Additional annotations for the DB migrator job: Optionally specify extra list of additional annotations for the dbMigrator job
      //
      // Default: `{}`
      withExtraJobAnnotations(extraJobAnnotations): { dbMigrator+: { job+: { extraJobAnnotations: extraJobAnnotations } } },
      // Additional annotations for the DB migrator job: Optionally specify extra list of additional annotations for the dbMigrator job
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withExtraJobAnnotationsMixin(extraJobAnnotations): { dbMigrator+: { job+: { extraJobAnnotations+: extraJobAnnotations } } },
      // Additional labels for the DB migrator job: Optionally specify extra list of additional labels for the dbMigrator job
      //
      // Default: `{}`
      withExtraJobLabels(extraJobLabels): { dbMigrator+: { job+: { extraJobLabels: extraJobLabels } } },
      // Additional labels for the DB migrator job: Optionally specify extra list of additional labels for the dbMigrator job
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withExtraJobLabelsMixin(extraJobLabels): { dbMigrator+: { job+: { extraJobLabels+: extraJobLabels } } },
      // Additional labels for the DB migrator pod: Optionally specify extra list of additional labels for the dbMigrator pod
      //
      // Default: `{}`
      withExtraPodLabels(extraPodLabels): { dbMigrator+: { job+: { extraPodLabels: extraPodLabels } } },
      // Additional labels for the DB migrator pod: Optionally specify extra list of additional labels for the dbMigrator pod
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withExtraPodLabelsMixin(extraPodLabels): { dbMigrator+: { job+: { extraPodLabels+: extraPodLabels } } },
      // Extra volume mounts: Optionally specify extra list of additional volume mounts for the dbMigrator job
      //
      // Default: `"[]"`
      withExtraVolumeMounts(extraVolumeMounts): { dbMigrator+: { job+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } },
      // Extra volume mounts: Optionally specify extra list of additional volume mounts for the dbMigrator job
      //
      // Default: `"[]"`
      //
      // **Note:** This function appends passed data to existing values
      withExtraVolumeMountsMixin(extraVolumeMounts): { dbMigrator+: { job+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } },
      // Extra volumes: Optionally specify extra list of additional volumes for the dbMigrator job
      //
      // Default: `"[]"`
      withExtraVolumes(extraVolumes): { dbMigrator+: { job+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } },
      // Extra volumes: Optionally specify extra list of additional volumes for the dbMigrator job
      //
      // Default: `"[]"`
      //
      // **Note:** This function appends passed data to existing values
      withExtraVolumesMixin(extraVolumes): { dbMigrator+: { job+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } },
      withImage(image): { dbMigrator+: { job+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { dbMigrator+: { job+: { image+: image } } },
      // DB migrator pod node selector
      //
      // Default: `{}`
      withNodeSelector(nodeSelector): { dbMigrator+: { job+: { nodeSelector: nodeSelector } } },
      // DB migrator pod node selector
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withNodeSelectorMixin(nodeSelector): { dbMigrator+: { job+: { nodeSelector+: nodeSelector } } },
      // DB migrator pod resource requirements
      //
      // Default: `{}`
      withResources(resources): { dbMigrator+: { job+: { resources: resources } } },
      // DB migrator pod resource requirements
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { dbMigrator+: { job+: { resources+: resources } } },
      // DB migrator pod security context
      //
      // Default: `{}`
      withSecurityContext(securityContext): { dbMigrator+: { job+: { securityContext: securityContext } } },
      // DB migrator pod security context
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { dbMigrator+: { job+: { securityContext+: securityContext } } },
      // Service account name
      //
      // Default: `"default"`
      withServiceAccountName(serviceAccountName): { dbMigrator+: { job+: { serviceAccountName: serviceAccountName } } },
      // Lifetime after finished execution: Limits the lifetime of the job after it has finished execution
      //
      // Default: `null`
      withTtlSecondsAfterFinished(ttlSecondsAfterFinished): { dbMigrator+: { job+: { ttlSecondsAfterFinished: ttlSecondsAfterFinished } } },
    },
    // Config directory path: Directory path where the configuration files should be mounted.
    //
    // Allowed values: `"/home/db-migrator/.cfg"`, `"/artifacthub/.cfg"`
    //
    // Default: `"/home/db-migrator/.cfg"`
    withConfigDir(configDir): { dbMigrator+: { configDir: configDir } },
    withJob(job): { dbMigrator+: { job: job } },
    // **Note:** This function merges passed data with existing values
    withJobMixin(job): { dbMigrator+: { job+: job } },
    // Load demo user and sample repositories
    //
    // Default: `true`
    withLoadSampleData(loadSampleData): { dbMigrator+: { loadSampleData: loadSampleData } },
  },
  email: {
    smtp: {
      // Authentication mechanism
      //
      // Allowed values: `"login"`, `"plain"`
      //
      // Default: `"plain"`
      withAuth(auth): { email+: { smtp+: { auth: auth } } },
      // SMTP host: This field is required if you want to enable email sending in Artifact Hub.
      //
      // Default: `""`
      withHost(host): { email+: { smtp+: { host: host } } },
      // SMTP password
      //
      // Default: `""`
      withPassword(password): { email+: { smtp+: { password: password } } },
      // SMTP port: This field is required if you want to enable email sending in Artifact Hub.
      //
      // Default: `587`
      withPort(port): { email+: { smtp+: { port: port } } },
      // SMTP username
      //
      // Default: `""`
      withUsername(username): { email+: { smtp+: { username: username } } },
    },
    // From address used in emails: This field is required if you want to enable email sending in Artifact Hub.
    //
    // Default: `""`
    withFrom(from): { email+: { from: from } },
    // From name used in emails
    //
    // Default: `""`
    withFromName(fromName): { email+: { fromName: fromName } },
    // Reply-to address used in emails
    //
    // Default: `""`
    withReplyTo(replyTo): { email+: { replyTo: replyTo } },
    withSmtp(smtp): { email+: { smtp: smtp } },
    // **Note:** This function merges passed data with existing values
    withSmtpMixin(smtp): { email+: { smtp+: smtp } },
  },
  events: {
    // Enable repository scanning errors events
    //
    // Default: `false`
    withScanningErrors(scanningErrors): { events+: { scanningErrors: scanningErrors } },
    // Enable repository tracking errors events
    //
    // Default: `false`
    withTrackingErrors(trackingErrors): { events+: { trackingErrors: trackingErrors } },
  },
  // Hub configuration
  hub: {
    analytics: {
      // Google Analytics tracking id
      //
      // Default: `""`
      withGaTrackingID(gaTrackingID): { hub+: { analytics+: { gaTrackingID: gaTrackingID } } },
    },
    deploy: {
      // Hub container security context
      containerSecurityContext: {
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        capabilities: {
          // Transforms each element using the function f.
          mapAdd(f): { hub+: { deploy+: { containerSecurityContext+: { capabilities+: { add: std.map(f, super.add) } } } } },
          // Transforms each element using the function f.
          mapDrop(f): { hub+: { deploy+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          // Added capabilities
          withAdd(add): { hub+: { deploy+: { containerSecurityContext+: { capabilities+: { add: if std.isArray(v=add) then add else [add] } } } } },
          // Added capabilities
          //
          // **Note:** This function appends passed data to existing values
          withAddMixin(add): { hub+: { deploy+: { containerSecurityContext+: { capabilities+: { add+: if std.isArray(v=add) then add else [add] } } } } },
          // Removed capabilities
          withDrop(drop): { hub+: { deploy+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // Removed capabilities
          //
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { hub+: { deploy+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        seLinuxOptions: {
          // Level is SELinux level label that applies to the container.
          withLevel(level): { hub+: { deploy+: { containerSecurityContext+: { seLinuxOptions+: { level: level } } } } },
          // Role is a SELinux role label that applies to the container.
          withRole(role): { hub+: { deploy+: { containerSecurityContext+: { seLinuxOptions+: { role: role } } } } },
          // Type is a SELinux type label that applies to the container.
          withType(type): { hub+: { deploy+: { containerSecurityContext+: { seLinuxOptions+: { type: type } } } } },
          // User is a SELinux user label that applies to the container.
          withUser(user): { hub+: { deploy+: { containerSecurityContext+: { seLinuxOptions+: { user: user } } } } },
        },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        seccompProfile: {
          // localhostProfile indicates a profile defined in a file on the node should be used. The profile must be preconfigured on the node to work. Must be a descending path, relative to the kubelet's configured seccomp profile location. Must only be set if type is "Localhost".
          withLocalhostProfile(localhostProfile): { hub+: { deploy+: { containerSecurityContext+: { seccompProfile+: { localhostProfile: localhostProfile } } } } },
          // type indicates which kind of seccomp profile will be applied. Valid options are:
          //
          // Localhost - a profile defined in a file on the node should be used. RuntimeDefault - the container runtime default profile should be used. Unconfined - no profile should be applied.
          withType(type): { hub+: { deploy+: { containerSecurityContext+: { seccompProfile+: { type: type } } } } },
        },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        windowsOptions: {
          // GMSACredentialSpec is where the GMSA admission webhook (https://github.com/kubernetes-sigs/windows-gmsa) inlines the contents of the GMSA credential spec named by the GMSACredentialSpecName field.
          withGmsaCredentialSpec(gmsaCredentialSpec): { hub+: { deploy+: { containerSecurityContext+: { windowsOptions+: { gmsaCredentialSpec: gmsaCredentialSpec } } } } },
          // GMSACredentialSpecName is the name of the GMSA credential spec to use.
          withGmsaCredentialSpecName(gmsaCredentialSpecName): { hub+: { deploy+: { containerSecurityContext+: { windowsOptions+: { gmsaCredentialSpecName: gmsaCredentialSpecName } } } } },
          // The UserName in Windows to run the entrypoint of the container process. Defaults to the user specified in image metadata if unspecified. May also be set in PodSecurityContext. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
          withRunAsUserName(runAsUserName): { hub+: { deploy+: { containerSecurityContext+: { windowsOptions+: { runAsUserName: runAsUserName } } } } },
        },
        // AllowPrivilegeEscalation controls whether a process can gain more privileges than its parent process. This bool directly controls if the no_new_privs flag will be set on the container process. AllowPrivilegeEscalation is true always when the container is: 1) run as Privileged 2) has CAP_SYS_ADMIN
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { hub+: { deploy+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        withCapabilities(capabilities): { hub+: { deploy+: { containerSecurityContext+: { capabilities: capabilities } } } },
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        //
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { hub+: { deploy+: { containerSecurityContext+: { capabilities+: capabilities } } } },
        // Run container in privileged mode. Processes in privileged containers are essentially equivalent to root on the host. Defaults to false.
        withPrivileged(privileged): { hub+: { deploy+: { containerSecurityContext+: { privileged: privileged } } } },
        // procMount denotes the type of proc mount to use for the containers. The default is DefaultProcMount which uses the container runtime defaults for readonly paths and masked paths. This requires the ProcMountType feature flag to be enabled.
        withProcMount(procMount): { hub+: { deploy+: { containerSecurityContext+: { procMount: procMount } } } },
        // Whether this container has a read-only root filesystem. Default is false.
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { hub+: { deploy+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
        // The GID to run the entrypoint of the container process. Uses runtime default if unset. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsGroup(runAsGroup): { hub+: { deploy+: { containerSecurityContext+: { runAsGroup: runAsGroup } } } },
        // Indicates that the container must run as a non-root user. If true, the Kubelet will validate the image at runtime to ensure that it does not run as UID 0 (root) and fail to start the container if it does. If unset or false, no such validation will be performed. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsNonRoot(runAsNonRoot): { hub+: { deploy+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } } },
        // The UID to run the entrypoint of the container process. Defaults to user specified in image metadata if unspecified. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsUser(runAsUser): { hub+: { deploy+: { containerSecurityContext+: { runAsUser: runAsUser } } } },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withSeLinuxOptions(seLinuxOptions): { hub+: { deploy+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } } },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        //
        // **Note:** This function merges passed data with existing values
        withSeLinuxOptionsMixin(seLinuxOptions): { hub+: { deploy+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } } },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        withSeccompProfile(seccompProfile): { hub+: { deploy+: { containerSecurityContext+: { seccompProfile: seccompProfile } } } },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        //
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { hub+: { deploy+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } } },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withWindowsOptions(windowsOptions): { hub+: { deploy+: { containerSecurityContext+: { windowsOptions: windowsOptions } } } },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        //
        // **Note:** This function merges passed data with existing values
        withWindowsOptionsMixin(windowsOptions): { hub+: { deploy+: { containerSecurityContext+: { windowsOptions+: windowsOptions } } } },
      },
      image: {
        // Hub image repository (without the tag)
        //
        // Default: `"artifacthub/hub"`
        withRepository(repository): { hub+: { deploy+: { image+: { repository: repository } } } },
      },
      // Init containers
      initContainers: {
        // Check DB readiness
        checkDbIsReady: {
          // Check DB readiness pod resource requirements
          resources: {
            // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
            withLimits(limits): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { resources+: { limits: limits } } } } } },
            // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
            //
            // **Note:** This function merges passed data with existing values
            withLimitsMixin(limits): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { resources+: { limits+: limits } } } } } },
            // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
            withRequests(requests): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { resources+: { requests: requests } } } } } },
            // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
            //
            // **Note:** This function merges passed data with existing values
            withRequestsMixin(requests): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { resources+: { requests+: requests } } } } } },
          },
          // Check DB readiness pod security context
          securityContext: {
            // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
            capabilities: {
              // Transforms each element using the function f.
              mapAdd(f): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { capabilities+: { add: std.map(f, super.add) } } } } } } },
              // Transforms each element using the function f.
              mapDrop(f): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } } } },
              // Added capabilities
              withAdd(add): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { capabilities+: { add: if std.isArray(v=add) then add else [add] } } } } } } },
              // Added capabilities
              //
              // **Note:** This function appends passed data to existing values
              withAddMixin(add): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { capabilities+: { add+: if std.isArray(v=add) then add else [add] } } } } } } },
              // Removed capabilities
              withDrop(drop): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } } } },
              // Removed capabilities
              //
              // **Note:** This function appends passed data to existing values
              withDropMixin(drop): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } } } },
            },
            // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
            seLinuxOptions: {
              // Level is SELinux level label that applies to the container.
              withLevel(level): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { seLinuxOptions+: { level: level } } } } } } },
              // Role is a SELinux role label that applies to the container.
              withRole(role): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { seLinuxOptions+: { role: role } } } } } } },
              // Type is a SELinux type label that applies to the container.
              withType(type): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { seLinuxOptions+: { type: type } } } } } } },
              // User is a SELinux user label that applies to the container.
              withUser(user): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { seLinuxOptions+: { user: user } } } } } } },
            },
            // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
            seccompProfile: {
              // localhostProfile indicates a profile defined in a file on the node should be used. The profile must be preconfigured on the node to work. Must be a descending path, relative to the kubelet's configured seccomp profile location. Must only be set if type is "Localhost".
              withLocalhostProfile(localhostProfile): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { seccompProfile+: { localhostProfile: localhostProfile } } } } } } },
              // type indicates which kind of seccomp profile will be applied. Valid options are:
              //
              // Localhost - a profile defined in a file on the node should be used. RuntimeDefault - the container runtime default profile should be used. Unconfined - no profile should be applied.
              withType(type): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { seccompProfile+: { type: type } } } } } } },
            },
            // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
            windowsOptions: {
              // GMSACredentialSpec is where the GMSA admission webhook (https://github.com/kubernetes-sigs/windows-gmsa) inlines the contents of the GMSA credential spec named by the GMSACredentialSpecName field.
              withGmsaCredentialSpec(gmsaCredentialSpec): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { windowsOptions+: { gmsaCredentialSpec: gmsaCredentialSpec } } } } } } },
              // GMSACredentialSpecName is the name of the GMSA credential spec to use.
              withGmsaCredentialSpecName(gmsaCredentialSpecName): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { windowsOptions+: { gmsaCredentialSpecName: gmsaCredentialSpecName } } } } } } },
              // The UserName in Windows to run the entrypoint of the container process. Defaults to the user specified in image metadata if unspecified. May also be set in PodSecurityContext. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
              withRunAsUserName(runAsUserName): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { windowsOptions+: { runAsUserName: runAsUserName } } } } } } },
            },
            // AllowPrivilegeEscalation controls whether a process can gain more privileges than its parent process. This bool directly controls if the no_new_privs flag will be set on the container process. AllowPrivilegeEscalation is true always when the container is: 1) run as Privileged 2) has CAP_SYS_ADMIN
            withAllowPrivilegeEscalation(allowPrivilegeEscalation): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } } } },
            // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
            withCapabilities(capabilities): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { capabilities: capabilities } } } } } },
            // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
            //
            // **Note:** This function merges passed data with existing values
            withCapabilitiesMixin(capabilities): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { capabilities+: capabilities } } } } } },
            // Run container in privileged mode. Processes in privileged containers are essentially equivalent to root on the host. Defaults to false.
            withPrivileged(privileged): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { privileged: privileged } } } } } },
            // procMount denotes the type of proc mount to use for the containers. The default is DefaultProcMount which uses the container runtime defaults for readonly paths and masked paths. This requires the ProcMountType feature flag to be enabled.
            withProcMount(procMount): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { procMount: procMount } } } } } },
            // Whether this container has a read-only root filesystem. Default is false.
            withReadOnlyRootFilesystem(readOnlyRootFilesystem): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } } } },
            // The GID to run the entrypoint of the container process. Uses runtime default if unset. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
            withRunAsGroup(runAsGroup): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { runAsGroup: runAsGroup } } } } } },
            // Indicates that the container must run as a non-root user. If true, the Kubelet will validate the image at runtime to ensure that it does not run as UID 0 (root) and fail to start the container if it does. If unset or false, no such validation will be performed. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
            withRunAsNonRoot(runAsNonRoot): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { runAsNonRoot: runAsNonRoot } } } } } },
            // The UID to run the entrypoint of the container process. Defaults to user specified in image metadata if unspecified. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
            withRunAsUser(runAsUser): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { runAsUser: runAsUser } } } } } },
            // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
            withSeLinuxOptions(seLinuxOptions): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { seLinuxOptions: seLinuxOptions } } } } } },
            // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
            //
            // **Note:** This function merges passed data with existing values
            withSeLinuxOptionsMixin(seLinuxOptions): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { seLinuxOptions+: seLinuxOptions } } } } } },
            // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
            withSeccompProfile(seccompProfile): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { seccompProfile: seccompProfile } } } } } },
            // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
            //
            // **Note:** This function merges passed data with existing values
            withSeccompProfileMixin(seccompProfile): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { seccompProfile+: seccompProfile } } } } } },
            // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
            withWindowsOptions(windowsOptions): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { windowsOptions: windowsOptions } } } } } },
            // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
            //
            // **Note:** This function merges passed data with existing values
            withWindowsOptionsMixin(windowsOptions): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: { windowsOptions+: windowsOptions } } } } } },
          },
          // Check DB readiness pod resource requirements
          //
          // Default: `{}`
          withResources(resources): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { resources: resources } } } } },
          // Check DB readiness pod resource requirements
          //
          // Default: `{}`
          //
          // **Note:** This function merges passed data with existing values
          withResourcesMixin(resources): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { resources+: resources } } } } },
          // Check DB readiness pod security context
          //
          // Default: `{}`
          withSecurityContext(securityContext): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext: securityContext } } } } },
          // Check DB readiness pod security context
          //
          // Default: `{}`
          //
          // **Note:** This function merges passed data with existing values
          withSecurityContextMixin(securityContext): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: { securityContext+: securityContext } } } } },
        },
        // Check DB migrator
        checkDbMigrator: {
          // image
          image: {
            // Check DB migrator repository
            //
            // Default: `"rancher/kubectl"`
            withRepository(repository): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { image+: { repository: repository } } } } } },
            // Check DB migrator tag: Tag used when pulling check-db-migrator initContainer image. Defaults to the K8s API version
            //
            // Default: `""`
            withTag(tag): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { image+: { tag: tag } } } } } },
          },
          // Check DB migrator pod resource requirements
          resources: {
            // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
            withLimits(limits): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { resources+: { limits: limits } } } } } },
            // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
            //
            // **Note:** This function merges passed data with existing values
            withLimitsMixin(limits): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { resources+: { limits+: limits } } } } } },
            // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
            withRequests(requests): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { resources+: { requests: requests } } } } } },
            // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
            //
            // **Note:** This function merges passed data with existing values
            withRequestsMixin(requests): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { resources+: { requests+: requests } } } } } },
          },
          // Check DB migrator pod security context
          securityContext: {
            // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
            capabilities: {
              // Transforms each element using the function f.
              mapAdd(f): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { capabilities+: { add: std.map(f, super.add) } } } } } } },
              // Transforms each element using the function f.
              mapDrop(f): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } } } },
              // Added capabilities
              withAdd(add): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { capabilities+: { add: if std.isArray(v=add) then add else [add] } } } } } } },
              // Added capabilities
              //
              // **Note:** This function appends passed data to existing values
              withAddMixin(add): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { capabilities+: { add+: if std.isArray(v=add) then add else [add] } } } } } } },
              // Removed capabilities
              withDrop(drop): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } } } },
              // Removed capabilities
              //
              // **Note:** This function appends passed data to existing values
              withDropMixin(drop): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } } } },
            },
            // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
            seLinuxOptions: {
              // Level is SELinux level label that applies to the container.
              withLevel(level): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { seLinuxOptions+: { level: level } } } } } } },
              // Role is a SELinux role label that applies to the container.
              withRole(role): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { seLinuxOptions+: { role: role } } } } } } },
              // Type is a SELinux type label that applies to the container.
              withType(type): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { seLinuxOptions+: { type: type } } } } } } },
              // User is a SELinux user label that applies to the container.
              withUser(user): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { seLinuxOptions+: { user: user } } } } } } },
            },
            // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
            seccompProfile: {
              // localhostProfile indicates a profile defined in a file on the node should be used. The profile must be preconfigured on the node to work. Must be a descending path, relative to the kubelet's configured seccomp profile location. Must only be set if type is "Localhost".
              withLocalhostProfile(localhostProfile): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { seccompProfile+: { localhostProfile: localhostProfile } } } } } } },
              // type indicates which kind of seccomp profile will be applied. Valid options are:
              //
              // Localhost - a profile defined in a file on the node should be used. RuntimeDefault - the container runtime default profile should be used. Unconfined - no profile should be applied.
              withType(type): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { seccompProfile+: { type: type } } } } } } },
            },
            // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
            windowsOptions: {
              // GMSACredentialSpec is where the GMSA admission webhook (https://github.com/kubernetes-sigs/windows-gmsa) inlines the contents of the GMSA credential spec named by the GMSACredentialSpecName field.
              withGmsaCredentialSpec(gmsaCredentialSpec): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { windowsOptions+: { gmsaCredentialSpec: gmsaCredentialSpec } } } } } } },
              // GMSACredentialSpecName is the name of the GMSA credential spec to use.
              withGmsaCredentialSpecName(gmsaCredentialSpecName): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { windowsOptions+: { gmsaCredentialSpecName: gmsaCredentialSpecName } } } } } } },
              // The UserName in Windows to run the entrypoint of the container process. Defaults to the user specified in image metadata if unspecified. May also be set in PodSecurityContext. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
              withRunAsUserName(runAsUserName): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { windowsOptions+: { runAsUserName: runAsUserName } } } } } } },
            },
            // AllowPrivilegeEscalation controls whether a process can gain more privileges than its parent process. This bool directly controls if the no_new_privs flag will be set on the container process. AllowPrivilegeEscalation is true always when the container is: 1) run as Privileged 2) has CAP_SYS_ADMIN
            withAllowPrivilegeEscalation(allowPrivilegeEscalation): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } } } },
            // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
            withCapabilities(capabilities): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { capabilities: capabilities } } } } } },
            // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
            //
            // **Note:** This function merges passed data with existing values
            withCapabilitiesMixin(capabilities): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { capabilities+: capabilities } } } } } },
            // Run container in privileged mode. Processes in privileged containers are essentially equivalent to root on the host. Defaults to false.
            withPrivileged(privileged): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { privileged: privileged } } } } } },
            // procMount denotes the type of proc mount to use for the containers. The default is DefaultProcMount which uses the container runtime defaults for readonly paths and masked paths. This requires the ProcMountType feature flag to be enabled.
            withProcMount(procMount): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { procMount: procMount } } } } } },
            // Whether this container has a read-only root filesystem. Default is false.
            withReadOnlyRootFilesystem(readOnlyRootFilesystem): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } } } },
            // The GID to run the entrypoint of the container process. Uses runtime default if unset. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
            withRunAsGroup(runAsGroup): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { runAsGroup: runAsGroup } } } } } },
            // Indicates that the container must run as a non-root user. If true, the Kubelet will validate the image at runtime to ensure that it does not run as UID 0 (root) and fail to start the container if it does. If unset or false, no such validation will be performed. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
            withRunAsNonRoot(runAsNonRoot): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { runAsNonRoot: runAsNonRoot } } } } } },
            // The UID to run the entrypoint of the container process. Defaults to user specified in image metadata if unspecified. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
            withRunAsUser(runAsUser): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { runAsUser: runAsUser } } } } } },
            // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
            withSeLinuxOptions(seLinuxOptions): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { seLinuxOptions: seLinuxOptions } } } } } },
            // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
            //
            // **Note:** This function merges passed data with existing values
            withSeLinuxOptionsMixin(seLinuxOptions): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { seLinuxOptions+: seLinuxOptions } } } } } },
            // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
            withSeccompProfile(seccompProfile): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { seccompProfile: seccompProfile } } } } } },
            // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
            //
            // **Note:** This function merges passed data with existing values
            withSeccompProfileMixin(seccompProfile): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { seccompProfile+: seccompProfile } } } } } },
            // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
            withWindowsOptions(windowsOptions): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { windowsOptions: windowsOptions } } } } } },
            // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
            //
            // **Note:** This function merges passed data with existing values
            withWindowsOptionsMixin(windowsOptions): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: { windowsOptions+: windowsOptions } } } } } },
          },
          // image
          withImage(image): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { image: image } } } } },
          // image
          //
          // **Note:** This function merges passed data with existing values
          withImageMixin(image): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { image+: image } } } } },
          // Check DB migrator pod resource requirements
          //
          // Default: `{}`
          withResources(resources): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { resources: resources } } } } },
          // Check DB migrator pod resource requirements
          //
          // Default: `{}`
          //
          // **Note:** This function merges passed data with existing values
          withResourcesMixin(resources): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { resources+: resources } } } } },
          // Check DB migrator pod security context
          //
          // Default: `{}`
          withSecurityContext(securityContext): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext: securityContext } } } } },
          // Check DB migrator pod security context
          //
          // Default: `{}`
          //
          // **Note:** This function merges passed data with existing values
          withSecurityContextMixin(securityContext): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: { securityContext+: securityContext } } } } },
        },
        // Check DB readiness
        withCheckDbIsReady(checkDbIsReady): { hub+: { deploy+: { initContainers+: { checkDbIsReady: checkDbIsReady } } } },
        // Check DB readiness
        //
        // **Note:** This function merges passed data with existing values
        withCheckDbIsReadyMixin(checkDbIsReady): { hub+: { deploy+: { initContainers+: { checkDbIsReady+: checkDbIsReady } } } },
        // Check DB migrator
        withCheckDbMigrator(checkDbMigrator): { hub+: { deploy+: { initContainers+: { checkDbMigrator: checkDbMigrator } } } },
        // Check DB migrator
        //
        // **Note:** This function merges passed data with existing values
        withCheckDbMigratorMixin(checkDbMigrator): { hub+: { deploy+: { initContainers+: { checkDbMigrator+: checkDbMigrator } } } },
      },
      // Hub pod liveness probe
      livenessProbe: {
        // One and only one of the following should be specified. Exec specifies the action to take.
        exec: {
          // Transforms each element using the function f.
          mapCommand(f): { hub+: { deploy+: { livenessProbe+: { exec+: { command: std.map(f, super.command) } } } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          withCommand(command): { hub+: { deploy+: { livenessProbe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          //
          // **Note:** This function appends passed data to existing values
          withCommandMixin(command): { hub+: { deploy+: { livenessProbe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } } },
        },
        // HTTPGet specifies the http request to perform.
        httpGet: {
          // Helpers to construct a single item of `httpHeaders`.
          //
          // Custom headers to set in the request. HTTP allows repeated headers.
          httpHeaders: {
            // The header field name
            withName(name): { name: name },
            // The header field value
            withValue(value): { value: value },
          },
          // Transforms each element using the function f.
          mapHttpHeaders(f): { hub+: { deploy+: { livenessProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } } } },
          // Transforms the element whose `name` matches using transformFunc.
          mapHttpHeadersByName(name, transformFunc): { hub+: { deploy+: { livenessProbe+: { httpGet+: { httpHeaders: [if c.name == name then transformFunc(c) else c for c in super.httpHeaders] } } } } },
          // Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
          withHost(host): { hub+: { deploy+: { livenessProbe+: { httpGet+: { host: host } } } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          withHttpHeaders(httpHeaders): { hub+: { deploy+: { livenessProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          //
          // **Note:** This function appends passed data to existing values
          withHttpHeadersMixin(httpHeaders): { hub+: { deploy+: { livenessProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } } },
          // Path to access on the HTTP server.
          withPath(path): { hub+: { deploy+: { livenessProbe+: { httpGet+: { path: path } } } } },
          // Name or number of the port to access on the container. Number must be in the range 1 to 65535. Name must be an IANA_SVC_NAME.
          withPort(port): { hub+: { deploy+: { livenessProbe+: { httpGet+: { port: port } } } } },
          // Scheme to use for connecting to the host. Defaults to HTTP.
          withScheme(scheme): { hub+: { deploy+: { livenessProbe+: { httpGet+: { scheme: scheme } } } } },
        },
        // TCPSocket specifies an action involving a TCP port. TCP hooks not yet supported
        tcpSocket: {
          // Optional: Host name to connect to, defaults to the pod IP.
          withHost(host): { hub+: { deploy+: { livenessProbe+: { tcpSocket+: { host: host } } } } },
          // Number or name of the port to access on the container. Number must be in the range 1 to 65535. Name must be an IANA_SVC_NAME.
          withPort(port): { hub+: { deploy+: { livenessProbe+: { tcpSocket+: { port: port } } } } },
        },
        // One and only one of the following should be specified. Exec specifies the action to take.
        withExec(exec): { hub+: { deploy+: { livenessProbe+: { exec: exec } } } },
        // One and only one of the following should be specified. Exec specifies the action to take.
        //
        // **Note:** This function merges passed data with existing values
        withExecMixin(exec): { hub+: { deploy+: { livenessProbe+: { exec+: exec } } } },
        // Minimum consecutive failures for the probe to be considered failed after having succeeded. Defaults to 3. Minimum value is 1.
        withFailureThreshold(failureThreshold): { hub+: { deploy+: { livenessProbe+: { failureThreshold: failureThreshold } } } },
        // HTTPGet specifies the http request to perform.
        withHttpGet(httpGet): { hub+: { deploy+: { livenessProbe+: { httpGet: httpGet } } } },
        // HTTPGet specifies the http request to perform.
        //
        // **Note:** This function merges passed data with existing values
        withHttpGetMixin(httpGet): { hub+: { deploy+: { livenessProbe+: { httpGet+: httpGet } } } },
        // Number of seconds after the container has started before liveness probes are initiated. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
        withInitialDelaySeconds(initialDelaySeconds): { hub+: { deploy+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } } },
        // How often (in seconds) to perform the probe. Default to 10 seconds. Minimum value is 1.
        withPeriodSeconds(periodSeconds): { hub+: { deploy+: { livenessProbe+: { periodSeconds: periodSeconds } } } },
        // Minimum consecutive successes for the probe to be considered successful after having failed. Defaults to 1. Must be 1 for liveness and startup. Minimum value is 1.
        withSuccessThreshold(successThreshold): { hub+: { deploy+: { livenessProbe+: { successThreshold: successThreshold } } } },
        // TCPSocket specifies an action involving a TCP port. TCP hooks not yet supported
        withTcpSocket(tcpSocket): { hub+: { deploy+: { livenessProbe+: { tcpSocket: tcpSocket } } } },
        // TCPSocket specifies an action involving a TCP port. TCP hooks not yet supported
        //
        // **Note:** This function merges passed data with existing values
        withTcpSocketMixin(tcpSocket): { hub+: { deploy+: { livenessProbe+: { tcpSocket+: tcpSocket } } } },
        // Number of seconds after which the probe times out. Defaults to 1 second. Minimum value is 1. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
        withTimeoutSeconds(timeoutSeconds): { hub+: { deploy+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } } },
      },
      // Transforms each element using the function f.
      mapExtraContainers(f): { hub+: { deploy+: { extraContainers: std.map(f, super.extraContainers) } } },
      // Transforms each element using the function f.
      mapExtraEnvVars(f): { hub+: { deploy+: { extraEnvVars: std.map(f, super.extraEnvVars) } } },
      // Transforms each element using the function f.
      mapExtraVolumeMounts(f): { hub+: { deploy+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } } },
      // Transforms each element using the function f.
      mapExtraVolumes(f): { hub+: { deploy+: { extraVolumes: std.map(f, super.extraVolumes) } } },
      // Transforms each element using the function f.
      mapReadinessGates(f): { hub+: { deploy+: { readinessGates: std.map(f, super.readinessGates) } } },
      // Helpers to construct a single item of `readinessGates`.
      //
      // Hub pod readiness gates
      readinessGates: {
        // ConditionType refers to a condition in the pod's condition list with matching type.
        withConditionType(conditionType): { conditionType: conditionType },
      },
      // Hub pod readiness probe
      readinessProbe: {
        // One and only one of the following should be specified. Exec specifies the action to take.
        exec: {
          // Transforms each element using the function f.
          mapCommand(f): { hub+: { deploy+: { readinessProbe+: { exec+: { command: std.map(f, super.command) } } } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          withCommand(command): { hub+: { deploy+: { readinessProbe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          //
          // **Note:** This function appends passed data to existing values
          withCommandMixin(command): { hub+: { deploy+: { readinessProbe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } } },
        },
        // HTTPGet specifies the http request to perform.
        httpGet: {
          // Helpers to construct a single item of `httpHeaders`.
          //
          // Custom headers to set in the request. HTTP allows repeated headers.
          httpHeaders: {
            // The header field name
            withName(name): { name: name },
            // The header field value
            withValue(value): { value: value },
          },
          // Transforms each element using the function f.
          mapHttpHeaders(f): { hub+: { deploy+: { readinessProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } } } },
          // Transforms the element whose `name` matches using transformFunc.
          mapHttpHeadersByName(name, transformFunc): { hub+: { deploy+: { readinessProbe+: { httpGet+: { httpHeaders: [if c.name == name then transformFunc(c) else c for c in super.httpHeaders] } } } } },
          // Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
          withHost(host): { hub+: { deploy+: { readinessProbe+: { httpGet+: { host: host } } } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          withHttpHeaders(httpHeaders): { hub+: { deploy+: { readinessProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          //
          // **Note:** This function appends passed data to existing values
          withHttpHeadersMixin(httpHeaders): { hub+: { deploy+: { readinessProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } } },
          // Path to access on the HTTP server.
          withPath(path): { hub+: { deploy+: { readinessProbe+: { httpGet+: { path: path } } } } },
          // Name or number of the port to access on the container. Number must be in the range 1 to 65535. Name must be an IANA_SVC_NAME.
          withPort(port): { hub+: { deploy+: { readinessProbe+: { httpGet+: { port: port } } } } },
          // Scheme to use for connecting to the host. Defaults to HTTP.
          withScheme(scheme): { hub+: { deploy+: { readinessProbe+: { httpGet+: { scheme: scheme } } } } },
        },
        // TCPSocket specifies an action involving a TCP port. TCP hooks not yet supported
        tcpSocket: {
          // Optional: Host name to connect to, defaults to the pod IP.
          withHost(host): { hub+: { deploy+: { readinessProbe+: { tcpSocket+: { host: host } } } } },
          // Number or name of the port to access on the container. Number must be in the range 1 to 65535. Name must be an IANA_SVC_NAME.
          withPort(port): { hub+: { deploy+: { readinessProbe+: { tcpSocket+: { port: port } } } } },
        },
        // One and only one of the following should be specified. Exec specifies the action to take.
        withExec(exec): { hub+: { deploy+: { readinessProbe+: { exec: exec } } } },
        // One and only one of the following should be specified. Exec specifies the action to take.
        //
        // **Note:** This function merges passed data with existing values
        withExecMixin(exec): { hub+: { deploy+: { readinessProbe+: { exec+: exec } } } },
        // Minimum consecutive failures for the probe to be considered failed after having succeeded. Defaults to 3. Minimum value is 1.
        withFailureThreshold(failureThreshold): { hub+: { deploy+: { readinessProbe+: { failureThreshold: failureThreshold } } } },
        // HTTPGet specifies the http request to perform.
        withHttpGet(httpGet): { hub+: { deploy+: { readinessProbe+: { httpGet: httpGet } } } },
        // HTTPGet specifies the http request to perform.
        //
        // **Note:** This function merges passed data with existing values
        withHttpGetMixin(httpGet): { hub+: { deploy+: { readinessProbe+: { httpGet+: httpGet } } } },
        // Number of seconds after the container has started before liveness probes are initiated. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
        withInitialDelaySeconds(initialDelaySeconds): { hub+: { deploy+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } } },
        // How often (in seconds) to perform the probe. Default to 10 seconds. Minimum value is 1.
        withPeriodSeconds(periodSeconds): { hub+: { deploy+: { readinessProbe+: { periodSeconds: periodSeconds } } } },
        // Minimum consecutive successes for the probe to be considered successful after having failed. Defaults to 1. Must be 1 for liveness and startup. Minimum value is 1.
        withSuccessThreshold(successThreshold): { hub+: { deploy+: { readinessProbe+: { successThreshold: successThreshold } } } },
        // TCPSocket specifies an action involving a TCP port. TCP hooks not yet supported
        withTcpSocket(tcpSocket): { hub+: { deploy+: { readinessProbe+: { tcpSocket: tcpSocket } } } },
        // TCPSocket specifies an action involving a TCP port. TCP hooks not yet supported
        //
        // **Note:** This function merges passed data with existing values
        withTcpSocketMixin(tcpSocket): { hub+: { deploy+: { readinessProbe+: { tcpSocket+: tcpSocket } } } },
        // Number of seconds after which the probe times out. Defaults to 1 second. Minimum value is 1. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
        withTimeoutSeconds(timeoutSeconds): { hub+: { deploy+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } } },
      },
      // Hub pod resource requirements
      resources: {
        // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
        withLimits(limits): { hub+: { deploy+: { resources+: { limits: limits } } } },
        // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
        //
        // **Note:** This function merges passed data with existing values
        withLimitsMixin(limits): { hub+: { deploy+: { resources+: { limits+: limits } } } },
        // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
        withRequests(requests): { hub+: { deploy+: { resources+: { requests: requests } } } },
        // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
        //
        // **Note:** This function merges passed data with existing values
        withRequestsMixin(requests): { hub+: { deploy+: { resources+: { requests+: requests } } } },
      },
      // Hub pod security context
      securityContext: {
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        capabilities: {
          // Transforms each element using the function f.
          mapAdd(f): { hub+: { deploy+: { securityContext+: { capabilities+: { add: std.map(f, super.add) } } } } },
          // Transforms each element using the function f.
          mapDrop(f): { hub+: { deploy+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          // Added capabilities
          withAdd(add): { hub+: { deploy+: { securityContext+: { capabilities+: { add: if std.isArray(v=add) then add else [add] } } } } },
          // Added capabilities
          //
          // **Note:** This function appends passed data to existing values
          withAddMixin(add): { hub+: { deploy+: { securityContext+: { capabilities+: { add+: if std.isArray(v=add) then add else [add] } } } } },
          // Removed capabilities
          withDrop(drop): { hub+: { deploy+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // Removed capabilities
          //
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { hub+: { deploy+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        seLinuxOptions: {
          // Level is SELinux level label that applies to the container.
          withLevel(level): { hub+: { deploy+: { securityContext+: { seLinuxOptions+: { level: level } } } } },
          // Role is a SELinux role label that applies to the container.
          withRole(role): { hub+: { deploy+: { securityContext+: { seLinuxOptions+: { role: role } } } } },
          // Type is a SELinux type label that applies to the container.
          withType(type): { hub+: { deploy+: { securityContext+: { seLinuxOptions+: { type: type } } } } },
          // User is a SELinux user label that applies to the container.
          withUser(user): { hub+: { deploy+: { securityContext+: { seLinuxOptions+: { user: user } } } } },
        },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        seccompProfile: {
          // localhostProfile indicates a profile defined in a file on the node should be used. The profile must be preconfigured on the node to work. Must be a descending path, relative to the kubelet's configured seccomp profile location. Must only be set if type is "Localhost".
          withLocalhostProfile(localhostProfile): { hub+: { deploy+: { securityContext+: { seccompProfile+: { localhostProfile: localhostProfile } } } } },
          // type indicates which kind of seccomp profile will be applied. Valid options are:
          //
          // Localhost - a profile defined in a file on the node should be used. RuntimeDefault - the container runtime default profile should be used. Unconfined - no profile should be applied.
          withType(type): { hub+: { deploy+: { securityContext+: { seccompProfile+: { type: type } } } } },
        },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        windowsOptions: {
          // GMSACredentialSpec is where the GMSA admission webhook (https://github.com/kubernetes-sigs/windows-gmsa) inlines the contents of the GMSA credential spec named by the GMSACredentialSpecName field.
          withGmsaCredentialSpec(gmsaCredentialSpec): { hub+: { deploy+: { securityContext+: { windowsOptions+: { gmsaCredentialSpec: gmsaCredentialSpec } } } } },
          // GMSACredentialSpecName is the name of the GMSA credential spec to use.
          withGmsaCredentialSpecName(gmsaCredentialSpecName): { hub+: { deploy+: { securityContext+: { windowsOptions+: { gmsaCredentialSpecName: gmsaCredentialSpecName } } } } },
          // The UserName in Windows to run the entrypoint of the container process. Defaults to the user specified in image metadata if unspecified. May also be set in PodSecurityContext. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
          withRunAsUserName(runAsUserName): { hub+: { deploy+: { securityContext+: { windowsOptions+: { runAsUserName: runAsUserName } } } } },
        },
        // AllowPrivilegeEscalation controls whether a process can gain more privileges than its parent process. This bool directly controls if the no_new_privs flag will be set on the container process. AllowPrivilegeEscalation is true always when the container is: 1) run as Privileged 2) has CAP_SYS_ADMIN
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { hub+: { deploy+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        withCapabilities(capabilities): { hub+: { deploy+: { securityContext+: { capabilities: capabilities } } } },
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        //
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { hub+: { deploy+: { securityContext+: { capabilities+: capabilities } } } },
        // Run container in privileged mode. Processes in privileged containers are essentially equivalent to root on the host. Defaults to false.
        withPrivileged(privileged): { hub+: { deploy+: { securityContext+: { privileged: privileged } } } },
        // procMount denotes the type of proc mount to use for the containers. The default is DefaultProcMount which uses the container runtime defaults for readonly paths and masked paths. This requires the ProcMountType feature flag to be enabled.
        withProcMount(procMount): { hub+: { deploy+: { securityContext+: { procMount: procMount } } } },
        // Whether this container has a read-only root filesystem. Default is false.
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { hub+: { deploy+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
        // The GID to run the entrypoint of the container process. Uses runtime default if unset. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsGroup(runAsGroup): { hub+: { deploy+: { securityContext+: { runAsGroup: runAsGroup } } } },
        // Indicates that the container must run as a non-root user. If true, the Kubelet will validate the image at runtime to ensure that it does not run as UID 0 (root) and fail to start the container if it does. If unset or false, no such validation will be performed. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsNonRoot(runAsNonRoot): { hub+: { deploy+: { securityContext+: { runAsNonRoot: runAsNonRoot } } } },
        // The UID to run the entrypoint of the container process. Defaults to user specified in image metadata if unspecified. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsUser(runAsUser): { hub+: { deploy+: { securityContext+: { runAsUser: runAsUser } } } },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withSeLinuxOptions(seLinuxOptions): { hub+: { deploy+: { securityContext+: { seLinuxOptions: seLinuxOptions } } } },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        //
        // **Note:** This function merges passed data with existing values
        withSeLinuxOptionsMixin(seLinuxOptions): { hub+: { deploy+: { securityContext+: { seLinuxOptions+: seLinuxOptions } } } },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        withSeccompProfile(seccompProfile): { hub+: { deploy+: { securityContext+: { seccompProfile: seccompProfile } } } },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        //
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { hub+: { deploy+: { securityContext+: { seccompProfile+: seccompProfile } } } },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withWindowsOptions(windowsOptions): { hub+: { deploy+: { securityContext+: { windowsOptions: windowsOptions } } } },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        //
        // **Note:** This function merges passed data with existing values
        withWindowsOptionsMixin(windowsOptions): { hub+: { deploy+: { securityContext+: { windowsOptions+: windowsOptions } } } },
      },
      // Hub container security context
      //
      // Default: `{}`
      withContainerSecurityContext(containerSecurityContext): { hub+: { deploy+: { containerSecurityContext: containerSecurityContext } } },
      // Hub container security context
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withContainerSecurityContextMixin(containerSecurityContext): { hub+: { deploy+: { containerSecurityContext+: containerSecurityContext } } },
      // Extra containers: Optionally specify extra list of additional containers for the hub deployment
      //
      // Default: `"[]"`
      withExtraContainers(extraContainers): { hub+: { deploy+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } } },
      // Extra containers: Optionally specify extra list of additional containers for the hub deployment
      //
      // Default: `"[]"`
      //
      // **Note:** This function appends passed data to existing values
      withExtraContainersMixin(extraContainers): { hub+: { deploy+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } } },
      // Extra deployment labels: Optionally specify extra list of additional labels for the hub deployment
      //
      // Default: `{}`
      withExtraDeploymentLabels(extraDeploymentLabels): { hub+: { deploy+: { extraDeploymentLabels: extraDeploymentLabels } } },
      // Extra deployment labels: Optionally specify extra list of additional labels for the hub deployment
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withExtraDeploymentLabelsMixin(extraDeploymentLabels): { hub+: { deploy+: { extraDeploymentLabels+: extraDeploymentLabels } } },
      // Extra environment variables: Optionally specify extra list of additional environment variables for the hub container
      //
      // Default: `"[]"`
      withExtraEnvVars(extraEnvVars): { hub+: { deploy+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } } },
      // Extra environment variables: Optionally specify extra list of additional environment variables for the hub container
      //
      // Default: `"[]"`
      //
      // **Note:** This function appends passed data to existing values
      withExtraEnvVarsMixin(extraEnvVars): { hub+: { deploy+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } } },
      // Extra pod labels: Optionally specify extra list of additional labels for the hub pods
      //
      // Default: `{}`
      withExtraPodLabels(extraPodLabels): { hub+: { deploy+: { extraPodLabels: extraPodLabels } } },
      // Extra pod labels: Optionally specify extra list of additional labels for the hub pods
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withExtraPodLabelsMixin(extraPodLabels): { hub+: { deploy+: { extraPodLabels+: extraPodLabels } } },
      // Extra volume mounts: Optionally specify extra list of additional volume mounts for the hub deployment
      //
      // Default: `"[]"`
      withExtraVolumeMounts(extraVolumeMounts): { hub+: { deploy+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } },
      // Extra volume mounts: Optionally specify extra list of additional volume mounts for the hub deployment
      //
      // Default: `"[]"`
      //
      // **Note:** This function appends passed data to existing values
      withExtraVolumeMountsMixin(extraVolumeMounts): { hub+: { deploy+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } },
      // Extra volumes: Optionally specify extra list of additional volumes for the hub deployment
      //
      // Default: `"[]"`
      withExtraVolumes(extraVolumes): { hub+: { deploy+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } },
      // Extra volumes: Optionally specify extra list of additional volumes for the hub deployment
      //
      // Default: `"[]"`
      //
      // **Note:** This function appends passed data to existing values
      withExtraVolumesMixin(extraVolumes): { hub+: { deploy+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } },
      withImage(image): { hub+: { deploy+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { hub+: { deploy+: { image+: image } } },
      // Init containers
      withInitContainers(initContainers): { hub+: { deploy+: { initContainers: initContainers } } },
      // Init containers
      //
      // **Note:** This function merges passed data with existing values
      withInitContainersMixin(initContainers): { hub+: { deploy+: { initContainers+: initContainers } } },
      // Hub pod liveness probe
      withLivenessProbe(livenessProbe): { hub+: { deploy+: { livenessProbe: livenessProbe } } },
      // Hub pod liveness probe
      //
      // **Note:** This function merges passed data with existing values
      withLivenessProbeMixin(livenessProbe): { hub+: { deploy+: { livenessProbe+: livenessProbe } } },
      // Hub pod node selector
      //
      // Default: `{}`
      withNodeSelector(nodeSelector): { hub+: { deploy+: { nodeSelector: nodeSelector } } },
      // Hub pod node selector
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withNodeSelectorMixin(nodeSelector): { hub+: { deploy+: { nodeSelector+: nodeSelector } } },
      // Hub pod readiness gates
      //
      // Default: `[]`
      withReadinessGates(readinessGates): { hub+: { deploy+: { readinessGates: if std.isArray(v=readinessGates) then readinessGates else [readinessGates] } } },
      // Hub pod readiness gates
      //
      // Default: `[]`
      //
      // **Note:** This function appends passed data to existing values
      withReadinessGatesMixin(readinessGates): { hub+: { deploy+: { readinessGates+: if std.isArray(v=readinessGates) then readinessGates else [readinessGates] } } },
      // Hub pod readiness probe
      withReadinessProbe(readinessProbe): { hub+: { deploy+: { readinessProbe: readinessProbe } } },
      // Hub pod readiness probe
      //
      // **Note:** This function merges passed data with existing values
      withReadinessProbeMixin(readinessProbe): { hub+: { deploy+: { readinessProbe+: readinessProbe } } },
      // Number of Hub replicas
      //
      // Default: `1`
      withReplicaCount(replicaCount): { hub+: { deploy+: { replicaCount: replicaCount } } },
      // Hub pod resource requirements
      //
      // Default: `{}`
      withResources(resources): { hub+: { deploy+: { resources: resources } } },
      // Hub pod resource requirements
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { hub+: { deploy+: { resources+: resources } } },
      // Hub pod security context
      //
      // Default: `{}`
      withSecurityContext(securityContext): { hub+: { deploy+: { securityContext: securityContext } } },
      // Hub pod security context
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { hub+: { deploy+: { securityContext+: securityContext } } },
    },
    ingress: {
      // Transforms each element using the function f.
      mapRules(f): { hub+: { ingress+: { rules: std.map(f, super.rules) } } },
      // Transforms each element using the function f.
      mapTls(f): { hub+: { ingress+: { tls: std.map(f, super.tls) } } },
      // Helpers to construct a single item of `rules`.
      //
      // Hub ingress rules
      rules: {
        // HTTPIngressRuleValue is a list of http selectors pointing to backends. In the example: http://<host>/<path>?<searchpart> -> backend where where parts of the url correspond to RFC 3986, this resource will be used to match against everything after the last '/' and before the first '?' or '#'.
        http: {
          // Transforms each element using the function f.
          mapPaths(f): { http+: { paths: std.map(f, super.paths) } },
          // Helpers to construct a single item of `paths`.
          //
          // A collection of paths that map requests to backends.
          paths: {
            // Backend defines the referenced service endpoint to which the traffic will be forwarded to.
            backend: {
              // Resource is an ObjectRef to another Kubernetes resource in the namespace of the Ingress object. If resource is specified, a service.Name and service.Port must not be specified. This is a mutually exclusive setting with "Service".
              resource: {
                // APIGroup is the group for the resource being referenced. If APIGroup is not specified, the specified Kind must be in the core API group. For any other third-party types, APIGroup is required.
                withApiGroup(apiGroup): { backend+: { resource+: { apiGroup: apiGroup } } },
                // Kind is the type of resource being referenced
                withKind(kind): { backend+: { resource+: { kind: kind } } },
                // Name is the name of resource being referenced
                withName(name): { backend+: { resource+: { name: name } } },
              },
              // Service references a Service as a Backend. This is a mutually exclusive setting with "Resource".
              service: {
                // Port of the referenced service. A port name or port number is required for a IngressServiceBackend.
                port: {
                  // Name is the name of the port on the Service. This is a mutually exclusive setting with "Number".
                  withName(name): { backend+: { service+: { port+: { name: name } } } },
                  // Number is the numerical port number (e.g. 80) on the Service. This is a mutually exclusive setting with "Name".
                  withNumber(number): { backend+: { service+: { port+: { number: number } } } },
                },
                // Name is the referenced service. The service must exist in the same namespace as the Ingress object.
                withName(name): { backend+: { service+: { name: name } } },
                // Port of the referenced service. A port name or port number is required for a IngressServiceBackend.
                withPort(port): { backend+: { service+: { port: port } } },
                // Port of the referenced service. A port name or port number is required for a IngressServiceBackend.
                //
                // **Note:** This function merges passed data with existing values
                withPortMixin(port): { backend+: { service+: { port+: port } } },
              },
              // Resource is an ObjectRef to another Kubernetes resource in the namespace of the Ingress object. If resource is specified, a service.Name and service.Port must not be specified. This is a mutually exclusive setting with "Service".
              withResource(resource): { backend+: { resource: resource } },
              // Resource is an ObjectRef to another Kubernetes resource in the namespace of the Ingress object. If resource is specified, a service.Name and service.Port must not be specified. This is a mutually exclusive setting with "Service".
              //
              // **Note:** This function merges passed data with existing values
              withResourceMixin(resource): { backend+: { resource+: resource } },
              // Service references a Service as a Backend. This is a mutually exclusive setting with "Resource".
              withService(service): { backend+: { service: service } },
              // Service references a Service as a Backend. This is a mutually exclusive setting with "Resource".
              //
              // **Note:** This function merges passed data with existing values
              withServiceMixin(service): { backend+: { service+: service } },
            },
            // Backend defines the referenced service endpoint to which the traffic will be forwarded to.
            withBackend(backend): { backend: backend },
            // Backend defines the referenced service endpoint to which the traffic will be forwarded to.
            //
            // **Note:** This function merges passed data with existing values
            withBackendMixin(backend): { backend+: backend },
            // Path is matched against the path of an incoming request. Currently it can contain characters disallowed from the conventional "path" part of a URL as defined by RFC 3986. Paths must begin with a '/'. When unspecified, all paths from incoming requests are matched.
            withPath(path): { path: path },
            // PathType determines the interpretation of the Path matching. PathType can be one of the following values: * Exact: Matches the URL path exactly. * Prefix: Matches based on a URL path prefix split by '/'. Matching is
            //   done on a path element by element basis. A path element refers is the
            //   list of labels in the path split by the '/' separator. A request is a
            //   match for path p if every p is an element-wise prefix of p of the
            //   request path. Note that if the last element of the path is a substring
            //   of the last element in request path, it is not a match (e.g. /foo/bar
            //   matches /foo/bar/baz, but does not match /foo/barbaz).
            // * ImplementationSpecific: Interpretation of the Path matching is up to
            //   the IngressClass. Implementations can treat this as a separate PathType
            //   or treat it identically to Prefix or Exact path types.
            // Implementations are required to support all path types.
            withPathType(pathType): { pathType: pathType },
          },
          // A collection of paths that map requests to backends.
          withPaths(paths): { http+: { paths: if std.isArray(v=paths) then paths else [paths] } },
          // A collection of paths that map requests to backends.
          //
          // **Note:** This function appends passed data to existing values
          withPathsMixin(paths): { http+: { paths+: if std.isArray(v=paths) then paths else [paths] } },
        },
        // Host is the fully qualified domain name of a network host, as defined by RFC 3986. Note the following deviations from the "host" part of the URI as defined in RFC 3986: 1. IPs are not allowed. Currently an IngressRuleValue can only apply to
        //    the IP in the Spec of the parent Ingress.
        // 2. The `:` delimiter is not respected because ports are not allowed.
        // 	  Currently the port of an Ingress is implicitly :80 for http and
        // 	  :443 for https.
        // Both these may change in the future. Incoming requests are matched against the host before the IngressRuleValue. If the host is unspecified, the Ingress routes all traffic based on the specified IngressRuleValue.
        //
        // Host can be "precise" which is a domain name without the terminating dot of a network host (e.g. "foo.bar.com") or "wildcard", which is a domain name prefixed with a single wildcard label (e.g. "*.foo.com"). The wildcard character '*' must appear by itself as the first DNS label and matches only a single label. You cannot have a wildcard label by itself (e.g. Host == "*"). Requests will be matched against the Host field in the following way: 1. If Host is precise, the request matches this rule if the http host header is equal to Host. 2. If Host is a wildcard, then the request matches this rule if the http host header is to equal to the suffix (removing the first label) of the wildcard rule.
        withHost(host): { host: host },
        // HTTPIngressRuleValue is a list of http selectors pointing to backends. In the example: http://<host>/<path>?<searchpart> -> backend where where parts of the url correspond to RFC 3986, this resource will be used to match against everything after the last '/' and before the first '?' or '#'.
        withHttp(http): { http: http },
        // HTTPIngressRuleValue is a list of http selectors pointing to backends. In the example: http://<host>/<path>?<searchpart> -> backend where where parts of the url correspond to RFC 3986, this resource will be used to match against everything after the last '/' and before the first '?' or '#'.
        //
        // **Note:** This function merges passed data with existing values
        withHttpMixin(http): { http+: http },
      },
      // Helpers to construct a single item of `tls`.
      //
      // Hub ingress tls
      tls: {
        // Transforms each element using the function f.
        mapHosts(f): { hosts: std.map(f, super.hosts) },
        // Hosts are a list of hosts included in the TLS certificate. The values in this list must match the name/s used in the tlsSecret. Defaults to the wildcard host setting for the loadbalancer controller fulfilling this Ingress, if left unspecified.
        withHosts(hosts): { hosts: if std.isArray(v=hosts) then hosts else [hosts] },
        // Hosts are a list of hosts included in the TLS certificate. The values in this list must match the name/s used in the tlsSecret. Defaults to the wildcard host setting for the loadbalancer controller fulfilling this Ingress, if left unspecified.
        //
        // **Note:** This function appends passed data to existing values
        withHostsMixin(hosts): { hosts+: if std.isArray(v=hosts) then hosts else [hosts] },
        // SecretName is the name of the secret used to terminate TLS traffic on port 443. Field is left optional to allow TLS routing based on SNI hostname alone. If the SNI host in a listener conflicts with the "Host" header field used by an IngressRule, the SNI host is used for termination and value of the Host header is used for routing.
        withSecretName(secretName): { secretName: secretName },
      },
      // Hub ingress annotations
      //
      // Default: `{}`
      withAnnotations(annotations): { hub+: { ingress+: { annotations: annotations } } },
      // Hub ingress annotations
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { hub+: { ingress+: { annotations+: annotations } } },
      // Enable default backend for Hub Ingress
      //
      // Default: `true`
      withDefaultBackendEnabled(defaultBackendEnabled): { hub+: { ingress+: { defaultBackendEnabled: defaultBackendEnabled } } },
      // Enable Hub ingress
      //
      // Default: `true`
      withEnabled(enabled): { hub+: { ingress+: { enabled: enabled } } },
      // Some extra labels to add to the ingress
      //
      // Default: `{}`
      withExtraLabels(extraLabels): { hub+: { ingress+: { extraLabels: extraLabels } } },
      // Some extra labels to add to the ingress
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withExtraLabelsMixin(extraLabels): { hub+: { ingress+: { extraLabels+: extraLabels } } },
      // Hub ingress class: The ingress class used for `spec.ingressClassName`
      //
      // Default: `""`
      withIngressClassName(ingressClassName): { hub+: { ingress+: { ingressClassName: ingressClassName } } },
      // Hub ingress rules
      //
      // Default: `[]`
      withRules(rules): { hub+: { ingress+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // Hub ingress rules
      //
      // Default: `[]`
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { hub+: { ingress+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
      // Hub ingress tls
      //
      // Default: `[]`
      withTls(tls): { hub+: { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } } },
      // Hub ingress tls
      //
      // Default: `[]`
      //
      // **Note:** This function appends passed data to existing values
      withTlsMixin(tls): { hub+: { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } } },
    },
    // RBAC
    rbac: {
      // Create RBAC: Enable creation and role and role binding
      //
      // Default: `true`
      withCreate(create): { hub+: { rbac+: { create: create } } },
    },
    server: {
      basicAuth: {
        // Enable Hub basic auth
        //
        // Default: `false`
        withEnabled(enabled): { hub+: { server+: { basicAuth+: { enabled: enabled } } } },
        // Hub basic auth password
        //
        // Default: `"hub"`
        withPassword(password): { hub+: { server+: { basicAuth+: { password: password } } } },
        // Hub basic auth username
        //
        // Default: `"changeme"`
        withUsername(username): { hub+: { server+: { basicAuth+: { username: username } } } },
      },
      cookie: {
        // Hub cookie hash key
        //
        // Default: `"default-unsafe-key"`
        withHashKey(hashKey): { hub+: { server+: { cookie+: { hashKey: hashKey } } } },
        // Enable Hub secure cookies
        //
        // Default: `false`
        withSecure(secure): { hub+: { server+: { cookie+: { secure: secure } } } },
      },
      csrf: {
        // CSRF authentication key
        //
        // Default: `"default-unsafe-key"`
        withAuthKey(authKey): { hub+: { server+: { csrf+: { authKey: authKey } } } },
        // CSRF secure cookie
        //
        // Default: `false`
        withSecure(secure): { hub+: { server+: { csrf+: { secure: secure } } } },
      },
      oauth: {
        github: {
          // Transforms each element using the function f.
          mapScopes(f): { hub+: { server+: { oauth+: { github+: { scopes: std.map(f, super.scopes) } } } } },
          // GitHub OAuth client id
          //
          // Default: `""`
          withClientID(clientID): { hub+: { server+: { oauth+: { github+: { clientID: clientID } } } } },
          // GitHub OAuth client secret
          //
          // Default: `""`
          withClientSecret(clientSecret): { hub+: { server+: { oauth+: { github+: { clientSecret: clientSecret } } } } },
          // Enable GitHub OAuth
          //
          // Default: `false`
          withEnabled(enabled): { hub+: { server+: { oauth+: { github+: { enabled: enabled } } } } },
          // GitHub OAuth redirect url
          //
          // Default: `""`
          withRedirectURL(redirectURL): { hub+: { server+: { oauth+: { github+: { redirectURL: redirectURL } } } } },
          // GitHub OAuth scopes
          //
          // Default: `["read:user","user:email"]`
          withScopes(scopes): { hub+: { server+: { oauth+: { github+: { scopes: if std.isArray(v=scopes) then scopes else [scopes] } } } } },
          // GitHub OAuth scopes
          //
          // Default: `["read:user","user:email"]`
          //
          // **Note:** This function appends passed data to existing values
          withScopesMixin(scopes): { hub+: { server+: { oauth+: { github+: { scopes+: if std.isArray(v=scopes) then scopes else [scopes] } } } } },
        },
        google: {
          // Transforms each element using the function f.
          mapScopes(f): { hub+: { server+: { oauth+: { google+: { scopes: std.map(f, super.scopes) } } } } },
          // Google oauth client id
          //
          // Default: `""`
          withClientID(clientID): { hub+: { server+: { oauth+: { google+: { clientID: clientID } } } } },
          // Google oauth client secret
          //
          // Default: `""`
          withClientSecret(clientSecret): { hub+: { server+: { oauth+: { google+: { clientSecret: clientSecret } } } } },
          // Enable Google oauth
          //
          // Default: `false`
          withEnabled(enabled): { hub+: { server+: { oauth+: { google+: { enabled: enabled } } } } },
          // Google oauth redirect url
          //
          // Default: `""`
          withRedirectURL(redirectURL): { hub+: { server+: { oauth+: { google+: { redirectURL: redirectURL } } } } },
          // Google oauth scopes
          //
          // Default: `["https://www.googleapis.com/auth/userinfo.email","https://www.googleapis.com/auth/userinfo.profile"]`
          withScopes(scopes): { hub+: { server+: { oauth+: { google+: { scopes: if std.isArray(v=scopes) then scopes else [scopes] } } } } },
          // Google oauth scopes
          //
          // Default: `["https://www.googleapis.com/auth/userinfo.email","https://www.googleapis.com/auth/userinfo.profile"]`
          //
          // **Note:** This function appends passed data to existing values
          withScopesMixin(scopes): { hub+: { server+: { oauth+: { google+: { scopes+: if std.isArray(v=scopes) then scopes else [scopes] } } } } },
        },
        oidc: {
          // Transforms each element using the function f.
          mapScopes(f): { hub+: { server+: { oauth+: { oidc+: { scopes: std.map(f, super.scopes) } } } } },
          // OpenID connect oauth client id
          //
          // Default: `""`
          withClientID(clientID): { hub+: { server+: { oauth+: { oidc+: { clientID: clientID } } } } },
          // OpenID connect oauth client secret
          //
          // Default: `""`
          withClientSecret(clientSecret): { hub+: { server+: { oauth+: { oidc+: { clientSecret: clientSecret } } } } },
          // Enable OIDC
          //
          // Default: `false`
          withEnabled(enabled): { hub+: { server+: { oauth+: { oidc+: { enabled: enabled } } } } },
          // OpenID connect issuer url
          //
          // Default: `""`
          withIssuerURL(issuerURL): { hub+: { server+: { oauth+: { oidc+: { issuerURL: issuerURL } } } } },
          // OpenID connect oauth redirect url
          //
          // Default: `""`
          withRedirectURL(redirectURL): { hub+: { server+: { oauth+: { oidc+: { redirectURL: redirectURL } } } } },
          // OpenID connect oauth scopes
          //
          // Default: `["openid","profile","email"]`
          withScopes(scopes): { hub+: { server+: { oauth+: { oidc+: { scopes: if std.isArray(v=scopes) then scopes else [scopes] } } } } },
          // OpenID connect oauth scopes
          //
          // Default: `["openid","profile","email"]`
          //
          // **Note:** This function appends passed data to existing values
          withScopesMixin(scopes): { hub+: { server+: { oauth+: { oidc+: { scopes+: if std.isArray(v=scopes) then scopes else [scopes] } } } } },
          // Skip email verified check
          //
          // Default: `false`
          withSkipEmailVerifiedCheck(skipEmailVerifiedCheck): { hub+: { server+: { oauth+: { oidc+: { skipEmailVerifiedCheck: skipEmailVerifiedCheck } } } } },
        },
        withGithub(github): { hub+: { server+: { oauth+: { github: github } } } },
        // **Note:** This function merges passed data with existing values
        withGithubMixin(github): { hub+: { server+: { oauth+: { github+: github } } } },
        withGoogle(google): { hub+: { server+: { oauth+: { google: google } } } },
        // **Note:** This function merges passed data with existing values
        withGoogleMixin(google): { hub+: { server+: { oauth+: { google+: google } } } },
        withOidc(oidc): { hub+: { server+: { oauth+: { oidc: oidc } } } },
        // **Note:** This function merges passed data with existing values
        withOidcMixin(oidc): { hub+: { server+: { oauth+: { oidc+: oidc } } } },
      },
      // Allow adding private repositories to the Hub
      //
      // Default: `false`
      withAllowPrivateRepositories(allowPrivateRepositories): { hub+: { server+: { allowPrivateRepositories: allowPrivateRepositories } } },
      // Allow new Users to Sign Up
      //
      // Default: `true`
      withAllowUserSignUp(allowUserSignUp): { hub+: { server+: { allowUserSignUp: allowUserSignUp } } },
      // Banners configuration file url
      //
      // Default: `""`
      withBannersURL(bannersURL): { hub+: { server+: { bannersURL: bannersURL } } },
      // Hub server base url
      //
      // Default: `""`
      withBaseURL(baseURL): { hub+: { server+: { baseURL: baseURL } } },
      withBasicAuth(basicAuth): { hub+: { server+: { basicAuth: basicAuth } } },
      // **Note:** This function merges passed data with existing values
      withBasicAuthMixin(basicAuth): { hub+: { server+: { basicAuth+: basicAuth } } },
      // Cache directory path: If set, the cache directory for the Helm client will be explicitly set (otherwise defaults to $HOME/.cache), and the directory will be mounted as ephemeral volume (emptyDir).
      //
      // Default: `""`
      withCacheDir(cacheDir): { hub+: { server+: { cacheDir: cacheDir } } },
      // Config directory path: Directory path where the configuration files should be mounted.
      //
      // Allowed values: `"/home/hub/.cfg"`, `"/artifacthub/.cfg"`
      //
      // Default: `"/home/hub/.cfg"`
      withConfigDir(configDir): { hub+: { server+: { configDir: configDir } } },
      withCookie(cookie): { hub+: { server+: { cookie: cookie } } },
      // **Note:** This function merges passed data with existing values
      withCookieMixin(cookie): { hub+: { server+: { cookie+: cookie } } },
      withCsrf(csrf): { hub+: { server+: { csrf: csrf } } },
      // **Note:** This function merges passed data with existing values
      withCsrfMixin(csrf): { hub+: { server+: { csrf+: csrf } } },
      // Message of the day: The message of the day will be displayed in a banner on the top of the Artifact Hub UI.
      //
      // Default: `""`
      withMotd(motd): { hub+: { server+: { motd: motd } } },
      // Message of the day severity: The color used for the banner will be based on the severity selected.
      //
      // Allowed values: `"info"`, `"warning"`, `"error"`
      //
      // Default: `"info"`
      withMotdSeverity(motdSeverity): { hub+: { server+: { motdSeverity: motdSeverity } } },
      withOauth(oauth): { hub+: { server+: { oauth: oauth } } },
      // **Note:** This function merges passed data with existing values
      withOauthMixin(oauth): { hub+: { server+: { oauth+: oauth } } },
      // Hub server shutdown timeout
      //
      // Default: `"10s"`
      withShutdownTimeout(shutdownTimeout): { hub+: { server+: { shutdownTimeout: shutdownTimeout } } },
      // X-Forwarded-For IP index
      //
      // Default: `0`
      withXffIndex(xffIndex): { hub+: { server+: { xffIndex: xffIndex } } },
    },
    service: {
      // Hub service port
      //
      // Default: `80`
      withPort(port): { hub+: { service+: { port: port } } },
      // Hub service type
      //
      // Default: `"NodePort"`
      withType(type): { hub+: { service+: { type: type } } },
    },
    // Artifact Hub service account
    serviceAccount: {
      // Automount service account token: Allows auto mount of the ServiceAccountToken on the servicea account created
      //
      // Default: `true`
      withAutomountServiceAccountToken(automountServiceAccountToken): { hub+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Create service account: Enables the creation of a ServiceAccount for the Artifact Hub pod
      //
      // Default: `true`
      withCreate(create): { hub+: { serviceAccount+: { create: create } } },
      // Service account name: The name of the ServiceAccount to use. If not set and create is true, a name is generated
      //
      // Default: `""`
      withName(name): { hub+: { serviceAccount+: { name: name } } },
    },
    theme: {
      // Colors used in the website
      colors: {
        // Primary color used in the website. For an optimal experience, it's better to use colors that play well with white fonts.
        //
        // Default: `"#417598"`
        withPrimary(primary): { hub+: { theme+: { colors+: { primary: primary } } } },
        // Secondary color used in the website, usually a darker version of the primary color. For an optimal experience, it's better to use colors that play well with white fonts.
        //
        // Default: `"#2D4857"`
        withSecondary(secondary): { hub+: { theme+: { colors+: { secondary: secondary } } } },
      },
      // Images used in the website
      images: {
        // URL of the image used for the Apple touch icon (192x192).
        //
        // Default: `"/static/media/logo192_v2.png"`
        withAppleTouchIcon192(appleTouchIcon192): { hub+: { theme+: { images+: { appleTouchIcon192: appleTouchIcon192 } } } },
        // URL of the image used for the Apple touch icon (512x512).
        //
        // Default: `"/static/media/logo512_v2.png"`
        withAppleTouchIcon512(appleTouchIcon512): { hub+: { theme+: { images+: { appleTouchIcon512: appleTouchIcon512 } } } },
        // Open Graph image: URL of the image used in the og:image tag. This image is displayed when an Artifact Hub link is shared in Twitter or Slack, for example. The URL must use `https`.
        //
        // Default: `"/static/media/artifactHub_v2.png"`
        withOpenGraphImage(openGraphImage): { hub+: { theme+: { images+: { openGraphImage: openGraphImage } } } },
        // Shortcut icon: URL of the image used for the shortcut icon (also known as favicon).
        //
        // Default: `"/static/media/logo_v2.png"`
        withShortcutIcon(shortcutIcon): { hub+: { theme+: { images+: { shortcutIcon: shortcutIcon } } } },
        // Website logo: URL of the logo used in the website header. For an optimal experience, it's better to use a white logo with transparent background, with no margin around it. It'll be displayed using a maximum height of 20px and a maximum width of 185px.
        //
        // Default: `"/static/media/logo/artifacthub-brand-white.svg"`
        withWebsiteLogo(websiteLogo): { hub+: { theme+: { images+: { websiteLogo: websiteLogo } } } },
      },
      // Transforms each element using the function f.
      mapSampleQueries(f): { hub+: { theme+: { sampleQueries: std.map(f, super.sampleQueries) } } },
      // Transforms the element whose `name` matches using transformFunc.
      mapSampleQueriesByName(name, transformFunc): { hub+: { theme+: { sampleQueries: [if c.name == name then transformFunc(c) else c for c in super.sampleQueries] } } },
      // Helpers to construct a single item of `sampleQueries`.
      //
      // Sample search queries used in home and no results found pages
      sampleQueries: {
        // Name of the search query. It will be displayed on the home and no results found pages.
        withName(name): { name: name },
        // Search query string: Query string that defines the search filters to use. Example: ts_query_web=prometheus&official=true
        withQuerystring(querystring): { querystring: querystring },
      },
      // Colors used in the website
      withColors(colors): { hub+: { theme+: { colors: colors } } },
      // Colors used in the website
      //
      // **Note:** This function merges passed data with existing values
      withColorsMixin(colors): { hub+: { theme+: { colors+: colors } } },
      // Images used in the website
      withImages(images): { hub+: { theme+: { images: images } } },
      // Images used in the website
      //
      // **Note:** This function merges passed data with existing values
      withImagesMixin(images): { hub+: { theme+: { images+: images } } },
      // Abuse report URL: URL to report abuses.
      withReportURL(reportURL): { hub+: { theme+: { reportURL: reportURL } } },
      // Sample search queries used in home and no results found pages
      //
      // Default: `[]`
      withSampleQueries(sampleQueries): { hub+: { theme+: { sampleQueries: if std.isArray(v=sampleQueries) then sampleQueries else [sampleQueries] } } },
      // Sample search queries used in home and no results found pages
      //
      // Default: `[]`
      //
      // **Note:** This function appends passed data to existing values
      withSampleQueriesMixin(sampleQueries): { hub+: { theme+: { sampleQueries+: if std.isArray(v=sampleQueries) then sampleQueries else [sampleQueries] } } },
      // Name of the site: This name is displayed in some places in the website and email templates. When a different value than the default one (Artifact Hub) is provided, the site enters `white label` mode. In this mode, some sections of the website are displayed in a more generic way, omitting certain parts that are unique to Artifact Hub.
      //
      // Default: `"Artifact Hub"`
      withSiteName(siteName): { hub+: { theme+: { siteName: siteName } } },
    },
    withAnalytics(analytics): { hub+: { analytics: analytics } },
    // **Note:** This function merges passed data with existing values
    withAnalyticsMixin(analytics): { hub+: { analytics+: analytics } },
    withDeploy(deploy): { hub+: { deploy: deploy } },
    // **Note:** This function merges passed data with existing values
    withDeployMixin(deploy): { hub+: { deploy+: deploy } },
    withIngress(ingress): { hub+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { hub+: { ingress+: ingress } },
    // RBAC
    withRbac(rbac): { hub+: { rbac: rbac } },
    // RBAC
    //
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { hub+: { rbac+: rbac } },
    withServer(server): { hub+: { server: server } },
    // **Note:** This function merges passed data with existing values
    withServerMixin(server): { hub+: { server+: server } },
    withService(service): { hub+: { service: service } },
    // Artifact Hub service account
    withServiceAccount(serviceAccount): { hub+: { serviceAccount: serviceAccount } },
    // Artifact Hub service account
    //
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { hub+: { serviceAccount+: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { hub+: { service+: service } },
    withTheme(theme): { hub+: { theme: theme } },
    // **Note:** This function merges passed data with existing values
    withThemeMixin(theme): { hub+: { theme+: theme } },
  },
  images: {
    // Store for images
    //
    // Allowed values: `"pg"`
    //
    // Default: `"pg"`
    withStore(store): { images+: { store: store } },
  },
  log: {
    // Log level
    //
    // Allowed values: `"trace"`, `"debug"`, `"info"`, `"warn"`, `"error"`, `"fatal"`, `"panic"`
    //
    // Default: `"info"`
    withLevel(level): { log+: { level: level } },
    // Enable pretty logging
    //
    // Default: `false`
    withPretty(pretty): { log+: { pretty: pretty } },
  },
  // Transforms each element using the function f.
  mapExtraDeploy(f): { extraDeploy: std.map(f, super.extraDeploy) },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // Values of the `postgresql` subchart.
  postgresql: {
    // Authentication configuration
    auth: {
      // PostgreSQL custom database: Name of the custom database to be created during the 1st initialization of PostgreSQL
      withDatabase(database): { postgresql+: { auth+: { database: database } } },
      // Enable "postgres" admin user: Assign a password to the "postgres" admin user. Otherwise, remote access will be blocked for this user
      withEnablePostgresUser(enablePostgresUser): { postgresql+: { auth+: { enablePostgresUser: enablePostgresUser } } },
      // Password for the custom user to create: Defaults to a random 10-character alphanumeric string if not set
      withPassword(password): { postgresql+: { auth+: { password: password } } },
      // Password for the "postgres" admin user: Defaults to a random 10-character alphanumeric string if not set
      withPostgresPassword(postgresPassword): { postgresql+: { auth+: { postgresPassword: postgresPassword } } },
      // Password for PostgreSQL replication user: Defaults to a random 10-character alphanumeric string if not set
      withReplicationPassword(replicationPassword): { postgresql+: { auth+: { replicationPassword: replicationPassword } } },
      // PostgreSQL replication user: Name of user used to manage replication.
      withReplicationUsername(replicationUsername): { postgresql+: { auth+: { replicationUsername: replicationUsername } } },
      // PostgreSQL custom user: Name of the custom user to be created during the 1st initialization of PostgreSQL. This user only has permissions on the PostgreSQL custom database
      withUsername(username): { postgresql+: { auth+: { username: username } } },
    },
    // Values of the `common` subchart.
    common: {
      // Default: `"common-chart"`
      withExampleValue(exampleValue): { postgresql+: { common+: { exampleValue: exampleValue } } },
    },
    metrics: {
      // Configure metrics exporter
      withEnabled(enabled): { postgresql+: { metrics+: { enabled: enabled } } },
    },
    persistence: {
      // Persistent Volume Size
      withSize(size): { postgresql+: { persistence+: { size: size } } },
    },
    // Replication Details
    replication: {
      // Enable Replication
      withEnabled(enabled): { postgresql+: { replication+: { enabled: enabled } } },
      // read Replicas
      withReadReplicas(readReplicas): { postgresql+: { replication+: { readReplicas: readReplicas } } },
    },
    // Required Resources: Configure resource requests
    resources: {
      requests: {
        // CPU Request
        withCpu(cpu): { postgresql+: { resources+: { requests+: { cpu: cpu } } } },
        // Memory Request
        withMemory(memory): { postgresql+: { resources+: { requests+: { memory: memory } } } },
      },
      withRequests(requests): { postgresql+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { postgresql+: { resources+: { requests+: requests } } },
    },
    volumePermissions: {
      // Enable Init Containers: Change the owner of the persist volume mountpoint to RunAsUser:fsGroup
      withEnabled(enabled): { postgresql+: { volumePermissions+: { enabled: enabled } } },
    },
    // PostgreSQL architecture: Allowed values: `standalone` or `replication`
    withArchitecture(architecture): { postgresql+: { architecture: architecture } },
    // Authentication configuration
    withAuth(auth): { postgresql+: { auth: auth } },
    // Authentication configuration
    //
    // **Note:** This function merges passed data with existing values
    withAuthMixin(auth): { postgresql+: { auth+: auth } },
    // Values of the `common` subchart.
    withCommon(common): { postgresql+: { common: common } },
    // Values of the `common` subchart.
    //
    // **Note:** This function merges passed data with existing values
    withCommonMixin(common): { postgresql+: { common+: common } },
    withMetrics(metrics): { postgresql+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { postgresql+: { metrics+: metrics } },
    withPersistence(persistence): { postgresql+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { postgresql+: { persistence+: persistence } },
    // Replication Details
    withReplication(replication): { postgresql+: { replication: replication } },
    // Replication Details
    //
    // **Note:** This function merges passed data with existing values
    withReplicationMixin(replication): { postgresql+: { replication+: replication } },
    // Required Resources: Configure resource requests
    withResources(resources): { postgresql+: { resources: resources } },
    // Required Resources: Configure resource requests
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { postgresql+: { resources+: resources } },
    withVolumePermissions(volumePermissions): { postgresql+: { volumePermissions: volumePermissions } },
    // **Note:** This function merges passed data with existing values
    withVolumePermissionsMixin(volumePermissions): { postgresql+: { volumePermissions+: volumePermissions } },
  },
  // Scanner configuration
  scanner: {
    cronjob: {
      // Scanner container security context
      containerSecurityContext: {
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        capabilities: {
          // Transforms each element using the function f.
          mapAdd(f): { scanner+: { cronjob+: { containerSecurityContext+: { capabilities+: { add: std.map(f, super.add) } } } } },
          // Transforms each element using the function f.
          mapDrop(f): { scanner+: { cronjob+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          // Added capabilities
          withAdd(add): { scanner+: { cronjob+: { containerSecurityContext+: { capabilities+: { add: if std.isArray(v=add) then add else [add] } } } } },
          // Added capabilities
          //
          // **Note:** This function appends passed data to existing values
          withAddMixin(add): { scanner+: { cronjob+: { containerSecurityContext+: { capabilities+: { add+: if std.isArray(v=add) then add else [add] } } } } },
          // Removed capabilities
          withDrop(drop): { scanner+: { cronjob+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // Removed capabilities
          //
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { scanner+: { cronjob+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        seLinuxOptions: {
          // Level is SELinux level label that applies to the container.
          withLevel(level): { scanner+: { cronjob+: { containerSecurityContext+: { seLinuxOptions+: { level: level } } } } },
          // Role is a SELinux role label that applies to the container.
          withRole(role): { scanner+: { cronjob+: { containerSecurityContext+: { seLinuxOptions+: { role: role } } } } },
          // Type is a SELinux type label that applies to the container.
          withType(type): { scanner+: { cronjob+: { containerSecurityContext+: { seLinuxOptions+: { type: type } } } } },
          // User is a SELinux user label that applies to the container.
          withUser(user): { scanner+: { cronjob+: { containerSecurityContext+: { seLinuxOptions+: { user: user } } } } },
        },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        seccompProfile: {
          // localhostProfile indicates a profile defined in a file on the node should be used. The profile must be preconfigured on the node to work. Must be a descending path, relative to the kubelet's configured seccomp profile location. Must only be set if type is "Localhost".
          withLocalhostProfile(localhostProfile): { scanner+: { cronjob+: { containerSecurityContext+: { seccompProfile+: { localhostProfile: localhostProfile } } } } },
          // type indicates which kind of seccomp profile will be applied. Valid options are:
          //
          // Localhost - a profile defined in a file on the node should be used. RuntimeDefault - the container runtime default profile should be used. Unconfined - no profile should be applied.
          withType(type): { scanner+: { cronjob+: { containerSecurityContext+: { seccompProfile+: { type: type } } } } },
        },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        windowsOptions: {
          // GMSACredentialSpec is where the GMSA admission webhook (https://github.com/kubernetes-sigs/windows-gmsa) inlines the contents of the GMSA credential spec named by the GMSACredentialSpecName field.
          withGmsaCredentialSpec(gmsaCredentialSpec): { scanner+: { cronjob+: { containerSecurityContext+: { windowsOptions+: { gmsaCredentialSpec: gmsaCredentialSpec } } } } },
          // GMSACredentialSpecName is the name of the GMSA credential spec to use.
          withGmsaCredentialSpecName(gmsaCredentialSpecName): { scanner+: { cronjob+: { containerSecurityContext+: { windowsOptions+: { gmsaCredentialSpecName: gmsaCredentialSpecName } } } } },
          // The UserName in Windows to run the entrypoint of the container process. Defaults to the user specified in image metadata if unspecified. May also be set in PodSecurityContext. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
          withRunAsUserName(runAsUserName): { scanner+: { cronjob+: { containerSecurityContext+: { windowsOptions+: { runAsUserName: runAsUserName } } } } },
        },
        // AllowPrivilegeEscalation controls whether a process can gain more privileges than its parent process. This bool directly controls if the no_new_privs flag will be set on the container process. AllowPrivilegeEscalation is true always when the container is: 1) run as Privileged 2) has CAP_SYS_ADMIN
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { scanner+: { cronjob+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        withCapabilities(capabilities): { scanner+: { cronjob+: { containerSecurityContext+: { capabilities: capabilities } } } },
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        //
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { scanner+: { cronjob+: { containerSecurityContext+: { capabilities+: capabilities } } } },
        // Run container in privileged mode. Processes in privileged containers are essentially equivalent to root on the host. Defaults to false.
        withPrivileged(privileged): { scanner+: { cronjob+: { containerSecurityContext+: { privileged: privileged } } } },
        // procMount denotes the type of proc mount to use for the containers. The default is DefaultProcMount which uses the container runtime defaults for readonly paths and masked paths. This requires the ProcMountType feature flag to be enabled.
        withProcMount(procMount): { scanner+: { cronjob+: { containerSecurityContext+: { procMount: procMount } } } },
        // Whether this container has a read-only root filesystem. Default is false.
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { scanner+: { cronjob+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
        // The GID to run the entrypoint of the container process. Uses runtime default if unset. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsGroup(runAsGroup): { scanner+: { cronjob+: { containerSecurityContext+: { runAsGroup: runAsGroup } } } },
        // Indicates that the container must run as a non-root user. If true, the Kubelet will validate the image at runtime to ensure that it does not run as UID 0 (root) and fail to start the container if it does. If unset or false, no such validation will be performed. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsNonRoot(runAsNonRoot): { scanner+: { cronjob+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } } },
        // The UID to run the entrypoint of the container process. Defaults to user specified in image metadata if unspecified. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsUser(runAsUser): { scanner+: { cronjob+: { containerSecurityContext+: { runAsUser: runAsUser } } } },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withSeLinuxOptions(seLinuxOptions): { scanner+: { cronjob+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } } },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        //
        // **Note:** This function merges passed data with existing values
        withSeLinuxOptionsMixin(seLinuxOptions): { scanner+: { cronjob+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } } },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        withSeccompProfile(seccompProfile): { scanner+: { cronjob+: { containerSecurityContext+: { seccompProfile: seccompProfile } } } },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        //
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { scanner+: { cronjob+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } } },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withWindowsOptions(windowsOptions): { scanner+: { cronjob+: { containerSecurityContext+: { windowsOptions: windowsOptions } } } },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        //
        // **Note:** This function merges passed data with existing values
        withWindowsOptionsMixin(windowsOptions): { scanner+: { cronjob+: { containerSecurityContext+: { windowsOptions+: windowsOptions } } } },
      },
      image: {
        // Scanner image repository (without the tag)
        //
        // Default: `"artifacthub/scanner"`
        withRepository(repository): { scanner+: { cronjob+: { image+: { repository: repository } } } },
      },
      // Transforms each element using the function f.
      mapExtraEnvVars(f): { scanner+: { cronjob+: { extraEnvVars: std.map(f, super.extraEnvVars) } } },
      // Transforms each element using the function f.
      mapExtraVolumeMounts(f): { scanner+: { cronjob+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } } },
      // Transforms each element using the function f.
      mapExtraVolumes(f): { scanner+: { cronjob+: { extraVolumes: std.map(f, super.extraVolumes) } } },
      // Scanner pod resource requirements
      resources: {
        // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
        withLimits(limits): { scanner+: { cronjob+: { resources+: { limits: limits } } } },
        // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
        //
        // **Note:** This function merges passed data with existing values
        withLimitsMixin(limits): { scanner+: { cronjob+: { resources+: { limits+: limits } } } },
        // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
        withRequests(requests): { scanner+: { cronjob+: { resources+: { requests: requests } } } },
        // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
        //
        // **Note:** This function merges passed data with existing values
        withRequestsMixin(requests): { scanner+: { cronjob+: { resources+: { requests+: requests } } } },
      },
      // Scanner pod security context
      securityContext: {
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        capabilities: {
          // Transforms each element using the function f.
          mapAdd(f): { scanner+: { cronjob+: { securityContext+: { capabilities+: { add: std.map(f, super.add) } } } } },
          // Transforms each element using the function f.
          mapDrop(f): { scanner+: { cronjob+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          // Added capabilities
          withAdd(add): { scanner+: { cronjob+: { securityContext+: { capabilities+: { add: if std.isArray(v=add) then add else [add] } } } } },
          // Added capabilities
          //
          // **Note:** This function appends passed data to existing values
          withAddMixin(add): { scanner+: { cronjob+: { securityContext+: { capabilities+: { add+: if std.isArray(v=add) then add else [add] } } } } },
          // Removed capabilities
          withDrop(drop): { scanner+: { cronjob+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // Removed capabilities
          //
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { scanner+: { cronjob+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        seLinuxOptions: {
          // Level is SELinux level label that applies to the container.
          withLevel(level): { scanner+: { cronjob+: { securityContext+: { seLinuxOptions+: { level: level } } } } },
          // Role is a SELinux role label that applies to the container.
          withRole(role): { scanner+: { cronjob+: { securityContext+: { seLinuxOptions+: { role: role } } } } },
          // Type is a SELinux type label that applies to the container.
          withType(type): { scanner+: { cronjob+: { securityContext+: { seLinuxOptions+: { type: type } } } } },
          // User is a SELinux user label that applies to the container.
          withUser(user): { scanner+: { cronjob+: { securityContext+: { seLinuxOptions+: { user: user } } } } },
        },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        seccompProfile: {
          // localhostProfile indicates a profile defined in a file on the node should be used. The profile must be preconfigured on the node to work. Must be a descending path, relative to the kubelet's configured seccomp profile location. Must only be set if type is "Localhost".
          withLocalhostProfile(localhostProfile): { scanner+: { cronjob+: { securityContext+: { seccompProfile+: { localhostProfile: localhostProfile } } } } },
          // type indicates which kind of seccomp profile will be applied. Valid options are:
          //
          // Localhost - a profile defined in a file on the node should be used. RuntimeDefault - the container runtime default profile should be used. Unconfined - no profile should be applied.
          withType(type): { scanner+: { cronjob+: { securityContext+: { seccompProfile+: { type: type } } } } },
        },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        windowsOptions: {
          // GMSACredentialSpec is where the GMSA admission webhook (https://github.com/kubernetes-sigs/windows-gmsa) inlines the contents of the GMSA credential spec named by the GMSACredentialSpecName field.
          withGmsaCredentialSpec(gmsaCredentialSpec): { scanner+: { cronjob+: { securityContext+: { windowsOptions+: { gmsaCredentialSpec: gmsaCredentialSpec } } } } },
          // GMSACredentialSpecName is the name of the GMSA credential spec to use.
          withGmsaCredentialSpecName(gmsaCredentialSpecName): { scanner+: { cronjob+: { securityContext+: { windowsOptions+: { gmsaCredentialSpecName: gmsaCredentialSpecName } } } } },
          // The UserName in Windows to run the entrypoint of the container process. Defaults to the user specified in image metadata if unspecified. May also be set in PodSecurityContext. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
          withRunAsUserName(runAsUserName): { scanner+: { cronjob+: { securityContext+: { windowsOptions+: { runAsUserName: runAsUserName } } } } },
        },
        // AllowPrivilegeEscalation controls whether a process can gain more privileges than its parent process. This bool directly controls if the no_new_privs flag will be set on the container process. AllowPrivilegeEscalation is true always when the container is: 1) run as Privileged 2) has CAP_SYS_ADMIN
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { scanner+: { cronjob+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        withCapabilities(capabilities): { scanner+: { cronjob+: { securityContext+: { capabilities: capabilities } } } },
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        //
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { scanner+: { cronjob+: { securityContext+: { capabilities+: capabilities } } } },
        // Run container in privileged mode. Processes in privileged containers are essentially equivalent to root on the host. Defaults to false.
        withPrivileged(privileged): { scanner+: { cronjob+: { securityContext+: { privileged: privileged } } } },
        // procMount denotes the type of proc mount to use for the containers. The default is DefaultProcMount which uses the container runtime defaults for readonly paths and masked paths. This requires the ProcMountType feature flag to be enabled.
        withProcMount(procMount): { scanner+: { cronjob+: { securityContext+: { procMount: procMount } } } },
        // Whether this container has a read-only root filesystem. Default is false.
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { scanner+: { cronjob+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
        // The GID to run the entrypoint of the container process. Uses runtime default if unset. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsGroup(runAsGroup): { scanner+: { cronjob+: { securityContext+: { runAsGroup: runAsGroup } } } },
        // Indicates that the container must run as a non-root user. If true, the Kubelet will validate the image at runtime to ensure that it does not run as UID 0 (root) and fail to start the container if it does. If unset or false, no such validation will be performed. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsNonRoot(runAsNonRoot): { scanner+: { cronjob+: { securityContext+: { runAsNonRoot: runAsNonRoot } } } },
        // The UID to run the entrypoint of the container process. Defaults to user specified in image metadata if unspecified. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsUser(runAsUser): { scanner+: { cronjob+: { securityContext+: { runAsUser: runAsUser } } } },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withSeLinuxOptions(seLinuxOptions): { scanner+: { cronjob+: { securityContext+: { seLinuxOptions: seLinuxOptions } } } },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        //
        // **Note:** This function merges passed data with existing values
        withSeLinuxOptionsMixin(seLinuxOptions): { scanner+: { cronjob+: { securityContext+: { seLinuxOptions+: seLinuxOptions } } } },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        withSeccompProfile(seccompProfile): { scanner+: { cronjob+: { securityContext+: { seccompProfile: seccompProfile } } } },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        //
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { scanner+: { cronjob+: { securityContext+: { seccompProfile+: seccompProfile } } } },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withWindowsOptions(windowsOptions): { scanner+: { cronjob+: { securityContext+: { windowsOptions: windowsOptions } } } },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        //
        // **Note:** This function merges passed data with existing values
        withWindowsOptionsMixin(windowsOptions): { scanner+: { cronjob+: { securityContext+: { windowsOptions+: windowsOptions } } } },
      },
      // Scanner container security context
      //
      // Default: `{}`
      withContainerSecurityContext(containerSecurityContext): { scanner+: { cronjob+: { containerSecurityContext: containerSecurityContext } } },
      // Scanner container security context
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withContainerSecurityContextMixin(containerSecurityContext): { scanner+: { cronjob+: { containerSecurityContext+: containerSecurityContext } } },
      // Extra cronjob labels: Optionally specify extra list of additional labels for the scanner cronjob
      //
      // Default: `{}`
      withExtraCronJobLabels(extraCronJobLabels): { scanner+: { cronjob+: { extraCronJobLabels: extraCronJobLabels } } },
      // Extra cronjob labels: Optionally specify extra list of additional labels for the scanner cronjob
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withExtraCronJobLabelsMixin(extraCronJobLabels): { scanner+: { cronjob+: { extraCronJobLabels+: extraCronJobLabels } } },
      // Extra environment variables: Optionally specify extra list of additional environment variables for the scanner container
      //
      // Default: `"[]"`
      withExtraEnvVars(extraEnvVars): { scanner+: { cronjob+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } } },
      // Extra environment variables: Optionally specify extra list of additional environment variables for the scanner container
      //
      // Default: `"[]"`
      //
      // **Note:** This function appends passed data to existing values
      withExtraEnvVarsMixin(extraEnvVars): { scanner+: { cronjob+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } } },
      // Extra job labels: Optionally specify extra list of additional labels for the jobs spawned by the scanner cronjob
      //
      // Default: `{}`
      withExtraJobLabels(extraJobLabels): { scanner+: { cronjob+: { extraJobLabels: extraJobLabels } } },
      // Extra job labels: Optionally specify extra list of additional labels for the jobs spawned by the scanner cronjob
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withExtraJobLabelsMixin(extraJobLabels): { scanner+: { cronjob+: { extraJobLabels+: extraJobLabels } } },
      // Extra volume mounts: Optionally specify extra list of additional volume mounts for the scanner cronjob
      //
      // Default: `"[]"`
      withExtraVolumeMounts(extraVolumeMounts): { scanner+: { cronjob+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } },
      // Extra volume mounts: Optionally specify extra list of additional volume mounts for the scanner cronjob
      //
      // Default: `"[]"`
      //
      // **Note:** This function appends passed data to existing values
      withExtraVolumeMountsMixin(extraVolumeMounts): { scanner+: { cronjob+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } },
      // Extra volumes: Optionally specify extra list of additional volumes for the scanner cronjob
      //
      // Default: `"[]"`
      withExtraVolumes(extraVolumes): { scanner+: { cronjob+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } },
      // Extra volumes: Optionally specify extra list of additional volumes for the scanner cronjob
      //
      // Default: `"[]"`
      //
      // **Note:** This function appends passed data to existing values
      withExtraVolumesMixin(extraVolumes): { scanner+: { cronjob+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } },
      withImage(image): { scanner+: { cronjob+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { scanner+: { cronjob+: { image+: image } } },
      // Scanner pod node selector
      //
      // Default: `{}`
      withNodeSelector(nodeSelector): { scanner+: { cronjob+: { nodeSelector: nodeSelector } } },
      // Scanner pod node selector
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withNodeSelectorMixin(nodeSelector): { scanner+: { cronjob+: { nodeSelector+: nodeSelector } } },
      // Scanner pod resource requirements
      //
      // Default: `{}`
      withResources(resources): { scanner+: { cronjob+: { resources: resources } } },
      // Scanner pod resource requirements
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { scanner+: { cronjob+: { resources+: resources } } },
      // Scanner pod security context
      //
      // Default: `{}`
      withSecurityContext(securityContext): { scanner+: { cronjob+: { securityContext: securityContext } } },
      // Scanner pod security context
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { scanner+: { cronjob+: { securityContext+: securityContext } } },
      // Service account name
      //
      // Default: `"default"`
      withServiceAccountName(serviceAccountName): { scanner+: { cronjob+: { serviceAccountName: serviceAccountName } } },
    },
    // Cache directory path: If set, the cache directory for the Trivy client will be explicitly set (otherwise defaults to $HOME/.cache), and the directory will be mounted as ephemeral volume (emptyDir). The Trivy Java DB (close to 1GiB) is stored in the cache directory, so it is downloaded again in each run with snapshots to scan.
    //
    // Default: `""`
    withCacheDir(cacheDir): { scanner+: { cacheDir: cacheDir } },
    // Snapshots to process concurrently
    //
    // Default: `3`
    withConcurrency(concurrency): { scanner+: { concurrency: concurrency } },
    // Config directory path: Directory path where the configuration files should be mounted.
    //
    // Allowed values: `"/home/scanner/.cfg"`, `"/artifacthub/.cfg"`
    //
    // Default: `"/home/scanner/.cfg"`
    withConfigDir(configDir): { scanner+: { configDir: configDir } },
    withCronjob(cronjob): { scanner+: { cronjob: cronjob } },
    // **Note:** This function merges passed data with existing values
    withCronjobMixin(cronjob): { scanner+: { cronjob+: cronjob } },
    // Enable security scanner cronjob
    //
    // Default: `true`
    withEnabled(enabled): { scanner+: { enabled: enabled } },
    // Maximum image size: Maximum size allowed for the images to scan, in bytes. It applies to the sum of the sizes of their compressed layers.
    //
    // Default: `4294967296`
    withMaxImageSize(maxImageSize): { scanner+: { maxImageSize: maxImageSize } },
    // Temporary directory path: Directory used to store the images being scanned. It'll be mounted as ephemeral volume (emptyDir).
    //
    // Default: `"/tmp/scanner"`
    withTmpDir(tmpDir): { scanner+: { tmpDir: tmpDir } },
    // Temporary directory size limit: Size limit of the temporary directory volume. Defaults to concurrency x (maxImageSize + 3GiB), plus 1GiB. Each scan can use up to maxImageSize + 2GiB for its image and the temporary files created by Trivy, with 1GiB more for what can be written before the limit is enforced, and the reports kept during a run can take 1GiB. The download of the Trivy Java DB, done before scanning in each run with snapshots to scan, can use up to 2GiB too.
    //
    // Default: `""`
    withTmpDirSizeLimit(tmpDirSizeLimit): { scanner+: { tmpDirSizeLimit: tmpDirSizeLimit } },
    // Trivy server url: Defaults to the Trivy service's internal URL. If Trivy is not enabled via this chart, the URL must be set to an external Trivy service.
    //
    // Default: `""`
    withTrivyURL(trivyURL): { scanner+: { trivyURL: trivyURL } },
  },
  // Tracker configuration
  tracker: {
    cronjob: {
      // Scanner container security context
      containerSecurityContext: {
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        capabilities: {
          // Transforms each element using the function f.
          mapAdd(f): { tracker+: { cronjob+: { containerSecurityContext+: { capabilities+: { add: std.map(f, super.add) } } } } },
          // Transforms each element using the function f.
          mapDrop(f): { tracker+: { cronjob+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          // Added capabilities
          withAdd(add): { tracker+: { cronjob+: { containerSecurityContext+: { capabilities+: { add: if std.isArray(v=add) then add else [add] } } } } },
          // Added capabilities
          //
          // **Note:** This function appends passed data to existing values
          withAddMixin(add): { tracker+: { cronjob+: { containerSecurityContext+: { capabilities+: { add+: if std.isArray(v=add) then add else [add] } } } } },
          // Removed capabilities
          withDrop(drop): { tracker+: { cronjob+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // Removed capabilities
          //
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { tracker+: { cronjob+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        seLinuxOptions: {
          // Level is SELinux level label that applies to the container.
          withLevel(level): { tracker+: { cronjob+: { containerSecurityContext+: { seLinuxOptions+: { level: level } } } } },
          // Role is a SELinux role label that applies to the container.
          withRole(role): { tracker+: { cronjob+: { containerSecurityContext+: { seLinuxOptions+: { role: role } } } } },
          // Type is a SELinux type label that applies to the container.
          withType(type): { tracker+: { cronjob+: { containerSecurityContext+: { seLinuxOptions+: { type: type } } } } },
          // User is a SELinux user label that applies to the container.
          withUser(user): { tracker+: { cronjob+: { containerSecurityContext+: { seLinuxOptions+: { user: user } } } } },
        },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        seccompProfile: {
          // localhostProfile indicates a profile defined in a file on the node should be used. The profile must be preconfigured on the node to work. Must be a descending path, relative to the kubelet's configured seccomp profile location. Must only be set if type is "Localhost".
          withLocalhostProfile(localhostProfile): { tracker+: { cronjob+: { containerSecurityContext+: { seccompProfile+: { localhostProfile: localhostProfile } } } } },
          // type indicates which kind of seccomp profile will be applied. Valid options are:
          //
          // Localhost - a profile defined in a file on the node should be used. RuntimeDefault - the container runtime default profile should be used. Unconfined - no profile should be applied.
          withType(type): { tracker+: { cronjob+: { containerSecurityContext+: { seccompProfile+: { type: type } } } } },
        },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        windowsOptions: {
          // GMSACredentialSpec is where the GMSA admission webhook (https://github.com/kubernetes-sigs/windows-gmsa) inlines the contents of the GMSA credential spec named by the GMSACredentialSpecName field.
          withGmsaCredentialSpec(gmsaCredentialSpec): { tracker+: { cronjob+: { containerSecurityContext+: { windowsOptions+: { gmsaCredentialSpec: gmsaCredentialSpec } } } } },
          // GMSACredentialSpecName is the name of the GMSA credential spec to use.
          withGmsaCredentialSpecName(gmsaCredentialSpecName): { tracker+: { cronjob+: { containerSecurityContext+: { windowsOptions+: { gmsaCredentialSpecName: gmsaCredentialSpecName } } } } },
          // The UserName in Windows to run the entrypoint of the container process. Defaults to the user specified in image metadata if unspecified. May also be set in PodSecurityContext. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
          withRunAsUserName(runAsUserName): { tracker+: { cronjob+: { containerSecurityContext+: { windowsOptions+: { runAsUserName: runAsUserName } } } } },
        },
        // AllowPrivilegeEscalation controls whether a process can gain more privileges than its parent process. This bool directly controls if the no_new_privs flag will be set on the container process. AllowPrivilegeEscalation is true always when the container is: 1) run as Privileged 2) has CAP_SYS_ADMIN
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { tracker+: { cronjob+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        withCapabilities(capabilities): { tracker+: { cronjob+: { containerSecurityContext+: { capabilities: capabilities } } } },
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        //
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { tracker+: { cronjob+: { containerSecurityContext+: { capabilities+: capabilities } } } },
        // Run container in privileged mode. Processes in privileged containers are essentially equivalent to root on the host. Defaults to false.
        withPrivileged(privileged): { tracker+: { cronjob+: { containerSecurityContext+: { privileged: privileged } } } },
        // procMount denotes the type of proc mount to use for the containers. The default is DefaultProcMount which uses the container runtime defaults for readonly paths and masked paths. This requires the ProcMountType feature flag to be enabled.
        withProcMount(procMount): { tracker+: { cronjob+: { containerSecurityContext+: { procMount: procMount } } } },
        // Whether this container has a read-only root filesystem. Default is false.
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { tracker+: { cronjob+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
        // The GID to run the entrypoint of the container process. Uses runtime default if unset. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsGroup(runAsGroup): { tracker+: { cronjob+: { containerSecurityContext+: { runAsGroup: runAsGroup } } } },
        // Indicates that the container must run as a non-root user. If true, the Kubelet will validate the image at runtime to ensure that it does not run as UID 0 (root) and fail to start the container if it does. If unset or false, no such validation will be performed. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsNonRoot(runAsNonRoot): { tracker+: { cronjob+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } } },
        // The UID to run the entrypoint of the container process. Defaults to user specified in image metadata if unspecified. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsUser(runAsUser): { tracker+: { cronjob+: { containerSecurityContext+: { runAsUser: runAsUser } } } },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withSeLinuxOptions(seLinuxOptions): { tracker+: { cronjob+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } } },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        //
        // **Note:** This function merges passed data with existing values
        withSeLinuxOptionsMixin(seLinuxOptions): { tracker+: { cronjob+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } } },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        withSeccompProfile(seccompProfile): { tracker+: { cronjob+: { containerSecurityContext+: { seccompProfile: seccompProfile } } } },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        //
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { tracker+: { cronjob+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } } },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withWindowsOptions(windowsOptions): { tracker+: { cronjob+: { containerSecurityContext+: { windowsOptions: windowsOptions } } } },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        //
        // **Note:** This function merges passed data with existing values
        withWindowsOptionsMixin(windowsOptions): { tracker+: { cronjob+: { containerSecurityContext+: { windowsOptions+: windowsOptions } } } },
      },
      image: {
        // Tracker image repository (without the tag)
        //
        // Default: `"artifacthub/tracker"`
        withRepository(repository): { tracker+: { cronjob+: { image+: { repository: repository } } } },
      },
      // Transforms each element using the function f.
      mapExtraEnvVars(f): { tracker+: { cronjob+: { extraEnvVars: std.map(f, super.extraEnvVars) } } },
      // Transforms each element using the function f.
      mapExtraVolumeMounts(f): { tracker+: { cronjob+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } } },
      // Transforms each element using the function f.
      mapExtraVolumes(f): { tracker+: { cronjob+: { extraVolumes: std.map(f, super.extraVolumes) } } },
      // Tracker pod resource requirements
      resources: {
        // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
        withLimits(limits): { tracker+: { cronjob+: { resources+: { limits: limits } } } },
        // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
        //
        // **Note:** This function merges passed data with existing values
        withLimitsMixin(limits): { tracker+: { cronjob+: { resources+: { limits+: limits } } } },
        // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
        withRequests(requests): { tracker+: { cronjob+: { resources+: { requests: requests } } } },
        // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
        //
        // **Note:** This function merges passed data with existing values
        withRequestsMixin(requests): { tracker+: { cronjob+: { resources+: { requests+: requests } } } },
      },
      // Tracker pod security context
      securityContext: {
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        capabilities: {
          // Transforms each element using the function f.
          mapAdd(f): { tracker+: { cronjob+: { securityContext+: { capabilities+: { add: std.map(f, super.add) } } } } },
          // Transforms each element using the function f.
          mapDrop(f): { tracker+: { cronjob+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          // Added capabilities
          withAdd(add): { tracker+: { cronjob+: { securityContext+: { capabilities+: { add: if std.isArray(v=add) then add else [add] } } } } },
          // Added capabilities
          //
          // **Note:** This function appends passed data to existing values
          withAddMixin(add): { tracker+: { cronjob+: { securityContext+: { capabilities+: { add+: if std.isArray(v=add) then add else [add] } } } } },
          // Removed capabilities
          withDrop(drop): { tracker+: { cronjob+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // Removed capabilities
          //
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { tracker+: { cronjob+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        seLinuxOptions: {
          // Level is SELinux level label that applies to the container.
          withLevel(level): { tracker+: { cronjob+: { securityContext+: { seLinuxOptions+: { level: level } } } } },
          // Role is a SELinux role label that applies to the container.
          withRole(role): { tracker+: { cronjob+: { securityContext+: { seLinuxOptions+: { role: role } } } } },
          // Type is a SELinux type label that applies to the container.
          withType(type): { tracker+: { cronjob+: { securityContext+: { seLinuxOptions+: { type: type } } } } },
          // User is a SELinux user label that applies to the container.
          withUser(user): { tracker+: { cronjob+: { securityContext+: { seLinuxOptions+: { user: user } } } } },
        },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        seccompProfile: {
          // localhostProfile indicates a profile defined in a file on the node should be used. The profile must be preconfigured on the node to work. Must be a descending path, relative to the kubelet's configured seccomp profile location. Must only be set if type is "Localhost".
          withLocalhostProfile(localhostProfile): { tracker+: { cronjob+: { securityContext+: { seccompProfile+: { localhostProfile: localhostProfile } } } } },
          // type indicates which kind of seccomp profile will be applied. Valid options are:
          //
          // Localhost - a profile defined in a file on the node should be used. RuntimeDefault - the container runtime default profile should be used. Unconfined - no profile should be applied.
          withType(type): { tracker+: { cronjob+: { securityContext+: { seccompProfile+: { type: type } } } } },
        },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        windowsOptions: {
          // GMSACredentialSpec is where the GMSA admission webhook (https://github.com/kubernetes-sigs/windows-gmsa) inlines the contents of the GMSA credential spec named by the GMSACredentialSpecName field.
          withGmsaCredentialSpec(gmsaCredentialSpec): { tracker+: { cronjob+: { securityContext+: { windowsOptions+: { gmsaCredentialSpec: gmsaCredentialSpec } } } } },
          // GMSACredentialSpecName is the name of the GMSA credential spec to use.
          withGmsaCredentialSpecName(gmsaCredentialSpecName): { tracker+: { cronjob+: { securityContext+: { windowsOptions+: { gmsaCredentialSpecName: gmsaCredentialSpecName } } } } },
          // The UserName in Windows to run the entrypoint of the container process. Defaults to the user specified in image metadata if unspecified. May also be set in PodSecurityContext. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
          withRunAsUserName(runAsUserName): { tracker+: { cronjob+: { securityContext+: { windowsOptions+: { runAsUserName: runAsUserName } } } } },
        },
        // AllowPrivilegeEscalation controls whether a process can gain more privileges than its parent process. This bool directly controls if the no_new_privs flag will be set on the container process. AllowPrivilegeEscalation is true always when the container is: 1) run as Privileged 2) has CAP_SYS_ADMIN
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { tracker+: { cronjob+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        withCapabilities(capabilities): { tracker+: { cronjob+: { securityContext+: { capabilities: capabilities } } } },
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        //
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { tracker+: { cronjob+: { securityContext+: { capabilities+: capabilities } } } },
        // Run container in privileged mode. Processes in privileged containers are essentially equivalent to root on the host. Defaults to false.
        withPrivileged(privileged): { tracker+: { cronjob+: { securityContext+: { privileged: privileged } } } },
        // procMount denotes the type of proc mount to use for the containers. The default is DefaultProcMount which uses the container runtime defaults for readonly paths and masked paths. This requires the ProcMountType feature flag to be enabled.
        withProcMount(procMount): { tracker+: { cronjob+: { securityContext+: { procMount: procMount } } } },
        // Whether this container has a read-only root filesystem. Default is false.
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { tracker+: { cronjob+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
        // The GID to run the entrypoint of the container process. Uses runtime default if unset. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsGroup(runAsGroup): { tracker+: { cronjob+: { securityContext+: { runAsGroup: runAsGroup } } } },
        // Indicates that the container must run as a non-root user. If true, the Kubelet will validate the image at runtime to ensure that it does not run as UID 0 (root) and fail to start the container if it does. If unset or false, no such validation will be performed. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsNonRoot(runAsNonRoot): { tracker+: { cronjob+: { securityContext+: { runAsNonRoot: runAsNonRoot } } } },
        // The UID to run the entrypoint of the container process. Defaults to user specified in image metadata if unspecified. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsUser(runAsUser): { tracker+: { cronjob+: { securityContext+: { runAsUser: runAsUser } } } },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withSeLinuxOptions(seLinuxOptions): { tracker+: { cronjob+: { securityContext+: { seLinuxOptions: seLinuxOptions } } } },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        //
        // **Note:** This function merges passed data with existing values
        withSeLinuxOptionsMixin(seLinuxOptions): { tracker+: { cronjob+: { securityContext+: { seLinuxOptions+: seLinuxOptions } } } },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        withSeccompProfile(seccompProfile): { tracker+: { cronjob+: { securityContext+: { seccompProfile: seccompProfile } } } },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        //
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { tracker+: { cronjob+: { securityContext+: { seccompProfile+: seccompProfile } } } },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withWindowsOptions(windowsOptions): { tracker+: { cronjob+: { securityContext+: { windowsOptions: windowsOptions } } } },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        //
        // **Note:** This function merges passed data with existing values
        withWindowsOptionsMixin(windowsOptions): { tracker+: { cronjob+: { securityContext+: { windowsOptions+: windowsOptions } } } },
      },
      // Scanner container security context
      //
      // Default: `{}`
      withContainerSecurityContext(containerSecurityContext): { tracker+: { cronjob+: { containerSecurityContext: containerSecurityContext } } },
      // Scanner container security context
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withContainerSecurityContextMixin(containerSecurityContext): { tracker+: { cronjob+: { containerSecurityContext+: containerSecurityContext } } },
      // Extra cronjob labels: Optionally specify extra list of additional labels for the tracker cronjob
      //
      // Default: `{}`
      withExtraCronJobLabels(extraCronJobLabels): { tracker+: { cronjob+: { extraCronJobLabels: extraCronJobLabels } } },
      // Extra cronjob labels: Optionally specify extra list of additional labels for the tracker cronjob
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withExtraCronJobLabelsMixin(extraCronJobLabels): { tracker+: { cronjob+: { extraCronJobLabels+: extraCronJobLabels } } },
      // Extra environment variables: Optionally specify extra list of additional environment variables for the tracker container
      //
      // Default: `"[]"`
      withExtraEnvVars(extraEnvVars): { tracker+: { cronjob+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } } },
      // Extra environment variables: Optionally specify extra list of additional environment variables for the tracker container
      //
      // Default: `"[]"`
      //
      // **Note:** This function appends passed data to existing values
      withExtraEnvVarsMixin(extraEnvVars): { tracker+: { cronjob+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } } },
      // Extra job labels: Optionally specify extra list of additional labels for the jobs spawned by the tracker cronjob
      //
      // Default: `{}`
      withExtraJobLabels(extraJobLabels): { tracker+: { cronjob+: { extraJobLabels: extraJobLabels } } },
      // Extra job labels: Optionally specify extra list of additional labels for the jobs spawned by the tracker cronjob
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withExtraJobLabelsMixin(extraJobLabels): { tracker+: { cronjob+: { extraJobLabels+: extraJobLabels } } },
      // Extra volume mounts: Optionally specify extra list of additional volume mounts for the tracker cronjob
      //
      // Default: `"[]"`
      withExtraVolumeMounts(extraVolumeMounts): { tracker+: { cronjob+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } },
      // Extra volume mounts: Optionally specify extra list of additional volume mounts for the tracker cronjob
      //
      // Default: `"[]"`
      //
      // **Note:** This function appends passed data to existing values
      withExtraVolumeMountsMixin(extraVolumeMounts): { tracker+: { cronjob+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } },
      // Extra volumes: Optionally specify extra list of additional volumes for the tracker cronjob
      //
      // Default: `"[]"`
      withExtraVolumes(extraVolumes): { tracker+: { cronjob+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } },
      // Extra volumes: Optionally specify extra list of additional volumes for the tracker cronjob
      //
      // Default: `"[]"`
      //
      // **Note:** This function appends passed data to existing values
      withExtraVolumesMixin(extraVolumes): { tracker+: { cronjob+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } },
      withImage(image): { tracker+: { cronjob+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { tracker+: { cronjob+: { image+: image } } },
      // Tracker pod node selector
      //
      // Default: `{}`
      withNodeSelector(nodeSelector): { tracker+: { cronjob+: { nodeSelector: nodeSelector } } },
      // Tracker pod node selector
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withNodeSelectorMixin(nodeSelector): { tracker+: { cronjob+: { nodeSelector+: nodeSelector } } },
      // Tracker pod resource requirements
      //
      // Default: `{}`
      withResources(resources): { tracker+: { cronjob+: { resources: resources } } },
      // Tracker pod resource requirements
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { tracker+: { cronjob+: { resources+: resources } } },
      // Tracker pod security context
      //
      // Default: `{}`
      withSecurityContext(securityContext): { tracker+: { cronjob+: { securityContext: securityContext } } },
      // Tracker pod security context
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { tracker+: { cronjob+: { securityContext+: securityContext } } },
      // Service account name
      //
      // Default: `"default"`
      withServiceAccountName(serviceAccountName): { tracker+: { cronjob+: { serviceAccountName: serviceAccountName } } },
    },
    // Transforms each element using the function f.
    mapRepositoriesKinds(f): { tracker+: { repositoriesKinds: std.map(f, super.repositoriesKinds) } },
    // Transforms each element using the function f.
    mapRepositoriesNames(f): { tracker+: { repositoriesNames: std.map(f, super.repositoriesNames) } },
    // Bypass digest check
    //
    // Default: `false`
    withBypassDigestCheck(bypassDigestCheck): { tracker+: { bypassDigestCheck: bypassDigestCheck } },
    // Cache directory path: If set, the cache directory for the Helm client will be explicitly set (otherwise defaults to $HOME/.cache), and the directory will be mounted as ephemeral volume (emptyDir).
    //
    // Default: `""`
    withCacheDir(cacheDir): { tracker+: { cacheDir: cacheDir } },
    // Repositories to process concurrently
    //
    // Default: `10`
    withConcurrency(concurrency): { tracker+: { concurrency: concurrency } },
    // Config directory path: Directory path where the configuration files should be mounted.
    //
    // Allowed values: `"/home/tracker/.cfg"`, `"/artifacthub/.cfg"`
    //
    // Default: `"/home/tracker/.cfg"`
    withConfigDir(configDir): { tracker+: { configDir: configDir } },
    withCronjob(cronjob): { tracker+: { cronjob: cronjob } },
    // **Note:** This function merges passed data with existing values
    withCronjobMixin(cronjob): { tracker+: { cronjob+: cronjob } },
    // Repositories kinds to process ([] = all): The following kinds are supported at the moment: falco, helm, olm, opa, tbaction, krew, helm-plugin, tekton-task, keda-scaler, coredns, keptn, tekton-pipeline, container, kubewarden, gatekeeper, kyverno, knative-client-plugin, backstage, argo-template, kubearmor, kcl, headlamp, inspektor-gadget, tekton-stepaction, meshery, opencost, radius, bootc, kagent
    //
    // Default: `[]`
    withRepositoriesKinds(repositoriesKinds): { tracker+: { repositoriesKinds: if std.isArray(v=repositoriesKinds) then repositoriesKinds else [repositoriesKinds] } },
    // Repositories kinds to process ([] = all): The following kinds are supported at the moment: falco, helm, olm, opa, tbaction, krew, helm-plugin, tekton-task, keda-scaler, coredns, keptn, tekton-pipeline, container, kubewarden, gatekeeper, kyverno, knative-client-plugin, backstage, argo-template, kubearmor, kcl, headlamp, inspektor-gadget, tekton-stepaction, meshery, opencost, radius, bootc, kagent
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withRepositoriesKindsMixin(repositoriesKinds): { tracker+: { repositoriesKinds+: if std.isArray(v=repositoriesKinds) then repositoriesKinds else [repositoriesKinds] } },
    // Repositories names to process ([] = all)
    //
    // Default: `[]`
    withRepositoriesNames(repositoriesNames): { tracker+: { repositoriesNames: if std.isArray(v=repositoriesNames) then repositoriesNames else [repositoriesNames] } },
    // Repositories names to process ([] = all)
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withRepositoriesNamesMixin(repositoriesNames): { tracker+: { repositoriesNames+: if std.isArray(v=repositoriesNames) then repositoriesNames else [repositoriesNames] } },
    // Maximum duration for the tracking of a single repository
    //
    // Default: `"15m"`
    withRepositoryTimeout(repositoryTimeout): { tracker+: { repositoryTimeout: repositoryTimeout } },
  },
  // Trivy configuration
  trivy: {
    deploy: {
      // Trivy pod liveness probe
      livenessProbe: {
        // One and only one of the following should be specified. Exec specifies the action to take.
        exec: {
          // Transforms each element using the function f.
          mapCommand(f): { trivy+: { deploy+: { livenessProbe+: { exec+: { command: std.map(f, super.command) } } } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          withCommand(command): { trivy+: { deploy+: { livenessProbe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          //
          // **Note:** This function appends passed data to existing values
          withCommandMixin(command): { trivy+: { deploy+: { livenessProbe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } } },
        },
        // HTTPGet specifies the http request to perform.
        httpGet: {
          // Helpers to construct a single item of `httpHeaders`.
          //
          // Custom headers to set in the request. HTTP allows repeated headers.
          httpHeaders: {
            // The header field name
            withName(name): { name: name },
            // The header field value
            withValue(value): { value: value },
          },
          // Transforms each element using the function f.
          mapHttpHeaders(f): { trivy+: { deploy+: { livenessProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } } } },
          // Transforms the element whose `name` matches using transformFunc.
          mapHttpHeadersByName(name, transformFunc): { trivy+: { deploy+: { livenessProbe+: { httpGet+: { httpHeaders: [if c.name == name then transformFunc(c) else c for c in super.httpHeaders] } } } } },
          // Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
          withHost(host): { trivy+: { deploy+: { livenessProbe+: { httpGet+: { host: host } } } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          withHttpHeaders(httpHeaders): { trivy+: { deploy+: { livenessProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          //
          // **Note:** This function appends passed data to existing values
          withHttpHeadersMixin(httpHeaders): { trivy+: { deploy+: { livenessProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } } },
          // Path to access on the HTTP server.
          withPath(path): { trivy+: { deploy+: { livenessProbe+: { httpGet+: { path: path } } } } },
          // Name or number of the port to access on the container. Number must be in the range 1 to 65535. Name must be an IANA_SVC_NAME.
          withPort(port): { trivy+: { deploy+: { livenessProbe+: { httpGet+: { port: port } } } } },
          // Scheme to use for connecting to the host. Defaults to HTTP.
          withScheme(scheme): { trivy+: { deploy+: { livenessProbe+: { httpGet+: { scheme: scheme } } } } },
        },
        // TCPSocket specifies an action involving a TCP port. TCP hooks not yet supported
        tcpSocket: {
          // Optional: Host name to connect to, defaults to the pod IP.
          withHost(host): { trivy+: { deploy+: { livenessProbe+: { tcpSocket+: { host: host } } } } },
          // Number or name of the port to access on the container. Number must be in the range 1 to 65535. Name must be an IANA_SVC_NAME.
          withPort(port): { trivy+: { deploy+: { livenessProbe+: { tcpSocket+: { port: port } } } } },
        },
        // One and only one of the following should be specified. Exec specifies the action to take.
        withExec(exec): { trivy+: { deploy+: { livenessProbe+: { exec: exec } } } },
        // One and only one of the following should be specified. Exec specifies the action to take.
        //
        // **Note:** This function merges passed data with existing values
        withExecMixin(exec): { trivy+: { deploy+: { livenessProbe+: { exec+: exec } } } },
        // Minimum consecutive failures for the probe to be considered failed after having succeeded. Defaults to 3. Minimum value is 1.
        withFailureThreshold(failureThreshold): { trivy+: { deploy+: { livenessProbe+: { failureThreshold: failureThreshold } } } },
        // HTTPGet specifies the http request to perform.
        withHttpGet(httpGet): { trivy+: { deploy+: { livenessProbe+: { httpGet: httpGet } } } },
        // HTTPGet specifies the http request to perform.
        //
        // **Note:** This function merges passed data with existing values
        withHttpGetMixin(httpGet): { trivy+: { deploy+: { livenessProbe+: { httpGet+: httpGet } } } },
        // Number of seconds after the container has started before liveness probes are initiated. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
        withInitialDelaySeconds(initialDelaySeconds): { trivy+: { deploy+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } } },
        // How often (in seconds) to perform the probe. Default to 10 seconds. Minimum value is 1.
        withPeriodSeconds(periodSeconds): { trivy+: { deploy+: { livenessProbe+: { periodSeconds: periodSeconds } } } },
        // Minimum consecutive successes for the probe to be considered successful after having failed. Defaults to 1. Must be 1 for liveness and startup. Minimum value is 1.
        withSuccessThreshold(successThreshold): { trivy+: { deploy+: { livenessProbe+: { successThreshold: successThreshold } } } },
        // TCPSocket specifies an action involving a TCP port. TCP hooks not yet supported
        withTcpSocket(tcpSocket): { trivy+: { deploy+: { livenessProbe+: { tcpSocket: tcpSocket } } } },
        // TCPSocket specifies an action involving a TCP port. TCP hooks not yet supported
        //
        // **Note:** This function merges passed data with existing values
        withTcpSocketMixin(tcpSocket): { trivy+: { deploy+: { livenessProbe+: { tcpSocket+: tcpSocket } } } },
        // Number of seconds after which the probe times out. Defaults to 1 second. Minimum value is 1. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
        withTimeoutSeconds(timeoutSeconds): { trivy+: { deploy+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } } },
      },
      // Transforms each element using the function f.
      mapExtraVolumeMounts(f): { trivy+: { deploy+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } } },
      // Transforms each element using the function f.
      mapExtraVolumes(f): { trivy+: { deploy+: { extraVolumes: std.map(f, super.extraVolumes) } } },
      // Trivy pod readiness probe
      readinessProbe: {
        // One and only one of the following should be specified. Exec specifies the action to take.
        exec: {
          // Transforms each element using the function f.
          mapCommand(f): { trivy+: { deploy+: { readinessProbe+: { exec+: { command: std.map(f, super.command) } } } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          withCommand(command): { trivy+: { deploy+: { readinessProbe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } } },
          // Command is the command line to execute inside the container, the working directory for the command  is root ('/') in the container's filesystem. The command is simply exec'd, it is not run inside a shell, so traditional shell instructions ('|', etc) won't work. To use a shell, you need to explicitly call out to that shell. Exit status of 0 is treated as live/healthy and non-zero is unhealthy.
          //
          // **Note:** This function appends passed data to existing values
          withCommandMixin(command): { trivy+: { deploy+: { readinessProbe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } } },
        },
        // HTTPGet specifies the http request to perform.
        httpGet: {
          // Helpers to construct a single item of `httpHeaders`.
          //
          // Custom headers to set in the request. HTTP allows repeated headers.
          httpHeaders: {
            // The header field name
            withName(name): { name: name },
            // The header field value
            withValue(value): { value: value },
          },
          // Transforms each element using the function f.
          mapHttpHeaders(f): { trivy+: { deploy+: { readinessProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } } } },
          // Transforms the element whose `name` matches using transformFunc.
          mapHttpHeadersByName(name, transformFunc): { trivy+: { deploy+: { readinessProbe+: { httpGet+: { httpHeaders: [if c.name == name then transformFunc(c) else c for c in super.httpHeaders] } } } } },
          // Host name to connect to, defaults to the pod IP. You probably want to set "Host" in httpHeaders instead.
          withHost(host): { trivy+: { deploy+: { readinessProbe+: { httpGet+: { host: host } } } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          withHttpHeaders(httpHeaders): { trivy+: { deploy+: { readinessProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } } },
          // Custom headers to set in the request. HTTP allows repeated headers.
          //
          // **Note:** This function appends passed data to existing values
          withHttpHeadersMixin(httpHeaders): { trivy+: { deploy+: { readinessProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } } } },
          // Path to access on the HTTP server.
          withPath(path): { trivy+: { deploy+: { readinessProbe+: { httpGet+: { path: path } } } } },
          // Name or number of the port to access on the container. Number must be in the range 1 to 65535. Name must be an IANA_SVC_NAME.
          withPort(port): { trivy+: { deploy+: { readinessProbe+: { httpGet+: { port: port } } } } },
          // Scheme to use for connecting to the host. Defaults to HTTP.
          withScheme(scheme): { trivy+: { deploy+: { readinessProbe+: { httpGet+: { scheme: scheme } } } } },
        },
        // TCPSocket specifies an action involving a TCP port. TCP hooks not yet supported
        tcpSocket: {
          // Optional: Host name to connect to, defaults to the pod IP.
          withHost(host): { trivy+: { deploy+: { readinessProbe+: { tcpSocket+: { host: host } } } } },
          // Number or name of the port to access on the container. Number must be in the range 1 to 65535. Name must be an IANA_SVC_NAME.
          withPort(port): { trivy+: { deploy+: { readinessProbe+: { tcpSocket+: { port: port } } } } },
        },
        // One and only one of the following should be specified. Exec specifies the action to take.
        withExec(exec): { trivy+: { deploy+: { readinessProbe+: { exec: exec } } } },
        // One and only one of the following should be specified. Exec specifies the action to take.
        //
        // **Note:** This function merges passed data with existing values
        withExecMixin(exec): { trivy+: { deploy+: { readinessProbe+: { exec+: exec } } } },
        // Minimum consecutive failures for the probe to be considered failed after having succeeded. Defaults to 3. Minimum value is 1.
        withFailureThreshold(failureThreshold): { trivy+: { deploy+: { readinessProbe+: { failureThreshold: failureThreshold } } } },
        // HTTPGet specifies the http request to perform.
        withHttpGet(httpGet): { trivy+: { deploy+: { readinessProbe+: { httpGet: httpGet } } } },
        // HTTPGet specifies the http request to perform.
        //
        // **Note:** This function merges passed data with existing values
        withHttpGetMixin(httpGet): { trivy+: { deploy+: { readinessProbe+: { httpGet+: httpGet } } } },
        // Number of seconds after the container has started before liveness probes are initiated. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
        withInitialDelaySeconds(initialDelaySeconds): { trivy+: { deploy+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } } },
        // How often (in seconds) to perform the probe. Default to 10 seconds. Minimum value is 1.
        withPeriodSeconds(periodSeconds): { trivy+: { deploy+: { readinessProbe+: { periodSeconds: periodSeconds } } } },
        // Minimum consecutive successes for the probe to be considered successful after having failed. Defaults to 1. Must be 1 for liveness and startup. Minimum value is 1.
        withSuccessThreshold(successThreshold): { trivy+: { deploy+: { readinessProbe+: { successThreshold: successThreshold } } } },
        // TCPSocket specifies an action involving a TCP port. TCP hooks not yet supported
        withTcpSocket(tcpSocket): { trivy+: { deploy+: { readinessProbe+: { tcpSocket: tcpSocket } } } },
        // TCPSocket specifies an action involving a TCP port. TCP hooks not yet supported
        //
        // **Note:** This function merges passed data with existing values
        withTcpSocketMixin(tcpSocket): { trivy+: { deploy+: { readinessProbe+: { tcpSocket+: tcpSocket } } } },
        // Number of seconds after which the probe times out. Defaults to 1 second. Minimum value is 1. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
        withTimeoutSeconds(timeoutSeconds): { trivy+: { deploy+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } } },
      },
      // Trivy pod resource requirements
      resources: {
        // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
        withLimits(limits): { trivy+: { deploy+: { resources+: { limits: limits } } } },
        // Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
        //
        // **Note:** This function merges passed data with existing values
        withLimitsMixin(limits): { trivy+: { deploy+: { resources+: { limits+: limits } } } },
        // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
        withRequests(requests): { trivy+: { deploy+: { resources+: { requests: requests } } } },
        // Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. More info: https://kubernetes.io/docs/concepts/configuration/manage-compute-resources-container/
        //
        // **Note:** This function merges passed data with existing values
        withRequestsMixin(requests): { trivy+: { deploy+: { resources+: { requests+: requests } } } },
      },
      // Trivy pod security context
      securityContext: {
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        capabilities: {
          // Transforms each element using the function f.
          mapAdd(f): { trivy+: { deploy+: { securityContext+: { capabilities+: { add: std.map(f, super.add) } } } } },
          // Transforms each element using the function f.
          mapDrop(f): { trivy+: { deploy+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          // Added capabilities
          withAdd(add): { trivy+: { deploy+: { securityContext+: { capabilities+: { add: if std.isArray(v=add) then add else [add] } } } } },
          // Added capabilities
          //
          // **Note:** This function appends passed data to existing values
          withAddMixin(add): { trivy+: { deploy+: { securityContext+: { capabilities+: { add+: if std.isArray(v=add) then add else [add] } } } } },
          // Removed capabilities
          withDrop(drop): { trivy+: { deploy+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // Removed capabilities
          //
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { trivy+: { deploy+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        seLinuxOptions: {
          // Level is SELinux level label that applies to the container.
          withLevel(level): { trivy+: { deploy+: { securityContext+: { seLinuxOptions+: { level: level } } } } },
          // Role is a SELinux role label that applies to the container.
          withRole(role): { trivy+: { deploy+: { securityContext+: { seLinuxOptions+: { role: role } } } } },
          // Type is a SELinux type label that applies to the container.
          withType(type): { trivy+: { deploy+: { securityContext+: { seLinuxOptions+: { type: type } } } } },
          // User is a SELinux user label that applies to the container.
          withUser(user): { trivy+: { deploy+: { securityContext+: { seLinuxOptions+: { user: user } } } } },
        },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        seccompProfile: {
          // localhostProfile indicates a profile defined in a file on the node should be used. The profile must be preconfigured on the node to work. Must be a descending path, relative to the kubelet's configured seccomp profile location. Must only be set if type is "Localhost".
          withLocalhostProfile(localhostProfile): { trivy+: { deploy+: { securityContext+: { seccompProfile+: { localhostProfile: localhostProfile } } } } },
          // type indicates which kind of seccomp profile will be applied. Valid options are:
          //
          // Localhost - a profile defined in a file on the node should be used. RuntimeDefault - the container runtime default profile should be used. Unconfined - no profile should be applied.
          withType(type): { trivy+: { deploy+: { securityContext+: { seccompProfile+: { type: type } } } } },
        },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        windowsOptions: {
          // GMSACredentialSpec is where the GMSA admission webhook (https://github.com/kubernetes-sigs/windows-gmsa) inlines the contents of the GMSA credential spec named by the GMSACredentialSpecName field.
          withGmsaCredentialSpec(gmsaCredentialSpec): { trivy+: { deploy+: { securityContext+: { windowsOptions+: { gmsaCredentialSpec: gmsaCredentialSpec } } } } },
          // GMSACredentialSpecName is the name of the GMSA credential spec to use.
          withGmsaCredentialSpecName(gmsaCredentialSpecName): { trivy+: { deploy+: { securityContext+: { windowsOptions+: { gmsaCredentialSpecName: gmsaCredentialSpecName } } } } },
          // The UserName in Windows to run the entrypoint of the container process. Defaults to the user specified in image metadata if unspecified. May also be set in PodSecurityContext. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
          withRunAsUserName(runAsUserName): { trivy+: { deploy+: { securityContext+: { windowsOptions+: { runAsUserName: runAsUserName } } } } },
        },
        // AllowPrivilegeEscalation controls whether a process can gain more privileges than its parent process. This bool directly controls if the no_new_privs flag will be set on the container process. AllowPrivilegeEscalation is true always when the container is: 1) run as Privileged 2) has CAP_SYS_ADMIN
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { trivy+: { deploy+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        withCapabilities(capabilities): { trivy+: { deploy+: { securityContext+: { capabilities: capabilities } } } },
        // The capabilities to add/drop when running containers. Defaults to the default set of capabilities granted by the container runtime.
        //
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { trivy+: { deploy+: { securityContext+: { capabilities+: capabilities } } } },
        // Run container in privileged mode. Processes in privileged containers are essentially equivalent to root on the host. Defaults to false.
        withPrivileged(privileged): { trivy+: { deploy+: { securityContext+: { privileged: privileged } } } },
        // procMount denotes the type of proc mount to use for the containers. The default is DefaultProcMount which uses the container runtime defaults for readonly paths and masked paths. This requires the ProcMountType feature flag to be enabled.
        withProcMount(procMount): { trivy+: { deploy+: { securityContext+: { procMount: procMount } } } },
        // Whether this container has a read-only root filesystem. Default is false.
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { trivy+: { deploy+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
        // The GID to run the entrypoint of the container process. Uses runtime default if unset. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsGroup(runAsGroup): { trivy+: { deploy+: { securityContext+: { runAsGroup: runAsGroup } } } },
        // Indicates that the container must run as a non-root user. If true, the Kubelet will validate the image at runtime to ensure that it does not run as UID 0 (root) and fail to start the container if it does. If unset or false, no such validation will be performed. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsNonRoot(runAsNonRoot): { trivy+: { deploy+: { securityContext+: { runAsNonRoot: runAsNonRoot } } } },
        // The UID to run the entrypoint of the container process. Defaults to user specified in image metadata if unspecified. May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withRunAsUser(runAsUser): { trivy+: { deploy+: { securityContext+: { runAsUser: runAsUser } } } },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withSeLinuxOptions(seLinuxOptions): { trivy+: { deploy+: { securityContext+: { seLinuxOptions: seLinuxOptions } } } },
        // The SELinux context to be applied to the container. If unspecified, the container runtime will allocate a random SELinux context for each container.  May also be set in PodSecurityContext.  If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        //
        // **Note:** This function merges passed data with existing values
        withSeLinuxOptionsMixin(seLinuxOptions): { trivy+: { deploy+: { securityContext+: { seLinuxOptions+: seLinuxOptions } } } },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        withSeccompProfile(seccompProfile): { trivy+: { deploy+: { securityContext+: { seccompProfile: seccompProfile } } } },
        // The seccomp options to use by this container. If seccomp options are provided at both the pod & container level, the container options override the pod options.
        //
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { trivy+: { deploy+: { securityContext+: { seccompProfile+: seccompProfile } } } },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        withWindowsOptions(windowsOptions): { trivy+: { deploy+: { securityContext+: { windowsOptions: windowsOptions } } } },
        // The Windows specific settings applied to all containers. If unspecified, the options from the PodSecurityContext will be used. If set in both SecurityContext and PodSecurityContext, the value specified in SecurityContext takes precedence.
        //
        // **Note:** This function merges passed data with existing values
        withWindowsOptionsMixin(windowsOptions): { trivy+: { deploy+: { securityContext+: { windowsOptions+: windowsOptions } } } },
      },
      // Extra deployment labels: Optionally specify extra list of additional labels for the trivy deployment
      //
      // Default: `{}`
      withExtraDeploymentLabels(extraDeploymentLabels): { trivy+: { deploy+: { extraDeploymentLabels: extraDeploymentLabels } } },
      // Extra deployment labels: Optionally specify extra list of additional labels for the trivy deployment
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withExtraDeploymentLabelsMixin(extraDeploymentLabels): { trivy+: { deploy+: { extraDeploymentLabels+: extraDeploymentLabels } } },
      // Extra pod labels: Optionally specify extra list of additional labels for the trivy pods
      //
      // Default: `{}`
      withExtraPodLabels(extraPodLabels): { trivy+: { deploy+: { extraPodLabels: extraPodLabels } } },
      // Extra pod labels: Optionally specify extra list of additional labels for the trivy pods
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withExtraPodLabelsMixin(extraPodLabels): { trivy+: { deploy+: { extraPodLabels+: extraPodLabels } } },
      // Extra volume mounts: Optionally specify extra list of additional volume mounts for the trivy deployment
      //
      // Default: `"[]"`
      withExtraVolumeMounts(extraVolumeMounts): { trivy+: { deploy+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } },
      // Extra volume mounts: Optionally specify extra list of additional volume mounts for the trivy deployment
      //
      // Default: `"[]"`
      //
      // **Note:** This function appends passed data to existing values
      withExtraVolumeMountsMixin(extraVolumeMounts): { trivy+: { deploy+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } },
      // Extra volumes: Optionally specify extra list of additional volumes for the trivy deployment
      //
      // Default: `"[]"`
      withExtraVolumes(extraVolumes): { trivy+: { deploy+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } },
      // Extra volumes: Optionally specify extra list of additional volumes for the trivy deployment
      //
      // Default: `"[]"`
      //
      // **Note:** This function appends passed data to existing values
      withExtraVolumesMixin(extraVolumes): { trivy+: { deploy+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } },
      // Trivy container image
      //
      // Default: `"aquasec/trivy:0.76.2"`
      withImage(image): { trivy+: { deploy+: { image: image } } },
      // Trivy pod liveness probe
      withLivenessProbe(livenessProbe): { trivy+: { deploy+: { livenessProbe: livenessProbe } } },
      // Trivy pod liveness probe
      //
      // **Note:** This function merges passed data with existing values
      withLivenessProbeMixin(livenessProbe): { trivy+: { deploy+: { livenessProbe+: livenessProbe } } },
      // Trivy pod node selector
      //
      // Default: `{}`
      withNodeSelector(nodeSelector): { trivy+: { deploy+: { nodeSelector: nodeSelector } } },
      // Trivy pod node selector
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withNodeSelectorMixin(nodeSelector): { trivy+: { deploy+: { nodeSelector+: nodeSelector } } },
      // Trivy pod readiness probe
      withReadinessProbe(readinessProbe): { trivy+: { deploy+: { readinessProbe: readinessProbe } } },
      // Trivy pod readiness probe
      //
      // **Note:** This function merges passed data with existing values
      withReadinessProbeMixin(readinessProbe): { trivy+: { deploy+: { readinessProbe+: readinessProbe } } },
      // Trivy pod resource requirements
      //
      // Default: `{}`
      withResources(resources): { trivy+: { deploy+: { resources: resources } } },
      // Trivy pod resource requirements
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { trivy+: { deploy+: { resources+: resources } } },
      // Trivy pod security context
      //
      // Default: `{}`
      withSecurityContext(securityContext): { trivy+: { deploy+: { securityContext: securityContext } } },
      // Trivy pod security context
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withSecurityContextMixin(securityContext): { trivy+: { deploy+: { securityContext+: securityContext } } },
    },
    persistence: {
      // Use persistent volume to store data
      //
      // Default: `false`
      withEnabled(enabled): { trivy+: { persistence+: { enabled: enabled } } },
      // Maximum Trivy scan cache size: Maximum size allowed for Trivy's scan cache (fanal.db) in bytes. When persistence is enabled, an init container clears fanal.db on pod startup if the Trivy version changed or if fanal.db exceeds this limit. This check only runs on pod startup and does not enforce the limit while Trivy is running. Set to 0 to disable the size check.
      //
      // Default: `0`
      withMaxCacheSize(maxCacheSize): { trivy+: { persistence+: { maxCacheSize: maxCacheSize } } },
      // Size of persistent volume claim
      //
      // Default: `"10Gi"`
      withSize(size): { trivy+: { persistence+: { size: size } } },
      // Type of persistent volume claim
      //
      // Default: `""`
      withStorageClassName(storageClassName): { trivy+: { persistence+: { storageClassName: storageClassName } } },
    },
    withDeploy(deploy): { trivy+: { deploy: deploy } },
    // **Note:** This function merges passed data with existing values
    withDeployMixin(deploy): { trivy+: { deploy+: deploy } },
    // Enable Trivy security scanner deployment: If the Trivy security scanner deployment is disabled while the scanner cronJob is enabled, Trivy must be deployed separately from this chart. Use `scanner.trivyURL` to reference the separate Trivy instance.
    //
    // Default: `true`
    withEnabled(enabled): { trivy+: { enabled: enabled } },
    withPersistence(persistence): { trivy+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { trivy+: { persistence+: persistence } },
  },
  // Common labels: Labels to add to all kubernetes resources provisioned by the helm chart
  //
  // Default: `{}`
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // Common labels: Labels to add to all kubernetes resources provisioned by the helm chart
  //
  // Default: `{}`
  //
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  withCreds(creds): { creds: creds },
  // **Note:** This function merges passed data with existing values
  withCredsMixin(creds): { creds+: creds },
  // Database configuration
  withDb(db): { db: db },
  // Database migrator configuration
  withDbMigrator(dbMigrator): { dbMigrator: dbMigrator },
  // Database migrator configuration
  //
  // **Note:** This function merges passed data with existing values
  withDbMigratorMixin(dbMigrator): { dbMigrator+: dbMigrator },
  // Database configuration
  //
  // **Note:** This function merges passed data with existing values
  withDbMixin(db): { db+: db },
  // Enable dynamic resource name prefix: Enabling the dynamic resource name prefix ensures that the resources are named dynamically based on the Helm installation's name. This allows multiple installations of this chart in a single Kubernetes namespace. The prefix can be defined by using the `fullnameOverride`.
  //
  // Default: `false`
  withDynamicResourceNamePrefixEnabled(dynamicResourceNamePrefixEnabled): { dynamicResourceNamePrefixEnabled: dynamicResourceNamePrefixEnabled },
  withEmail(email): { email: email },
  // **Note:** This function merges passed data with existing values
  withEmailMixin(email): { email+: email },
  withEvents(events): { events: events },
  // **Note:** This function merges passed data with existing values
  withEventsMixin(events): { events+: events },
  // Extra deploy objects: Extra objects to deploy (value evaluated as a template)
  //
  // Default: `"[]"`
  withExtraDeploy(extraDeploy): { extraDeploy: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // Extra deploy objects: Extra objects to deploy (value evaluated as a template)
  //
  // Default: `"[]"`
  //
  // **Note:** This function appends passed data to existing values
  withExtraDeployMixin(extraDeploy): { extraDeploy+: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // Fullname override: Overwrites the installation's fullname generation (used for the dynamic resource name prefix).
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  // Hub configuration
  withHub(hub): { hub: hub },
  // Hub configuration
  //
  // **Note:** This function merges passed data with existing values
  withHubMixin(hub): { hub+: hub },
  // Default: `[]`
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // Default: `[]`
  //
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // Tag used when pulling images: Defaults to the Chart's appVersion, prefixed with a 'v'.
  //
  // Default: `""`
  withImageTag(imageTag): { imageTag: imageTag },
  withImages(images): { images: images },
  // **Note:** This function merges passed data with existing values
  withImagesMixin(images): { images+: images },
  withLog(log): { log: log },
  // **Note:** This function merges passed data with existing values
  withLogMixin(log): { log+: log },
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // Default node selector used by pods
  //
  // Default: `{}`
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // Default node selector used by pods
  //
  // Default: `{}`
  //
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  // Values of the `postgresql` subchart.
  withPostgresql(postgresql): { postgresql: postgresql },
  // Values of the `postgresql` subchart.
  //
  // **Note:** This function merges passed data with existing values
  withPostgresqlMixin(postgresql): { postgresql+: postgresql },
  // Default: `"IfNotPresent"`
  withPullPolicy(pullPolicy): { pullPolicy: pullPolicy },
  // Enable restricted HTTP client: Artifact Hub makes external HTTP requests for several purposes, like getting repositories metadata, dispatching webhooks, etc. When this option is enabled, requests to the private network space as well as to some other special addresses won't be allowed. Proxies configured using environment variables won't be used, as the restrictions could not be enforced on the final destination. Requests made to log in using GitHub, Google or OIDC, whose endpoints are not user-controlled, are not restricted and can use those proxies.
  //
  // Default: `false`
  withRestrictedHTTPClient(restrictedHTTPClient): { restrictedHTTPClient: restrictedHTTPClient },
  // Scanner configuration
  withScanner(scanner): { scanner: scanner },
  // Scanner configuration
  //
  // **Note:** This function merges passed data with existing values
  withScannerMixin(scanner): { scanner+: scanner },
  // Tracker configuration
  withTracker(tracker): { tracker: tracker },
  // Tracker configuration
  //
  // **Note:** This function merges passed data with existing values
  withTrackerMixin(tracker): { tracker+: tracker },
  // Trivy configuration
  withTrivy(trivy): { trivy: trivy },
  // Trivy configuration
  //
  // **Note:** This function merges passed data with existing values
  withTrivyMixin(trivy): { trivy+: trivy },
}
