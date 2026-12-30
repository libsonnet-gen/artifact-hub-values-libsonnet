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
  // Limits applied to the content obtained from repositories
  limits: {
    // Maximum git repository size: Maximum size allowed for a git repository, in bytes. It applies to the data received when cloning it, to the sum of the sizes of the objects it contains and to the sum of the sizes of its files. Repositories that exceed it are not processed. While a repository is being cloned, it can take up to about three times this size in the temporary directory.
    //
    // Default: `8589934592`
    withGitRepositorySize(gitRepositorySize): { limits+: { gitRepositorySize: gitRepositorySize } },
    // Maximum Helm chart archive size: Maximum size allowed for a Helm chart archive, in bytes. Chart versions with a larger archive are not processed.
    //
    // Default: `20971520`
    withHelmChartArchiveSize(helmChartArchiveSize): { limits+: { helmChartArchiveSize: helmChartArchiveSize } },
    // Maximum Helm repository index file size: Maximum size allowed for the index file of a Helm repository, in bytes. Repositories with a larger index file are not processed.
    //
    // Default: `52428800`
    withHelmIndexSize(helmIndexSize): { limits+: { helmIndexSize: helmIndexSize } },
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
    // Maximum report size: Maximum size allowed for the report generated for an image, in bytes. Images with a larger report are not scanned.
    //
    // Default: `52428800`
    withMaxReportSize(maxReportSize): { scanner+: { maxReportSize: maxReportSize } },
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
      // Tracker container security context
      //
      // Default: `{}`
      withContainerSecurityContext(containerSecurityContext): { tracker+: { cronjob+: { containerSecurityContext: containerSecurityContext } } },
      // Tracker container security context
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
      // Transforms each element using the function f.
      mapExtraVolumeMounts(f): { trivy+: { deploy+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } } },
      // Transforms each element using the function f.
      mapExtraVolumes(f): { trivy+: { deploy+: { extraVolumes: std.map(f, super.extraVolumes) } } },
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
  // Limits applied to the content obtained from repositories
  withLimits(limits): { limits: limits },
  // Limits applied to the content obtained from repositories
  //
  // **Note:** This function merges passed data with existing values
  withLimitsMixin(limits): { limits+: limits },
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
