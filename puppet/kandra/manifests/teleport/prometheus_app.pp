define kandra::teleport::prometheus_app (
  $port,
  $description = '',
  $order = '50',
) {
  $app_name = regsubst("${facts['networking']['hostname']}-${name}", '_', '-', 'G')
  kandra::teleport::application { $app_name:
    port        => $port,
    order       => $order,
    description => $description,
    labels      => {
      type     => 'prometheus',
      instance => $facts['networking']['hostname'],
      exporter => $name,
      aws_role => $facts.dig('ec2_metadata', 'tags', 'instance', 'role'),
    },
  }
}
