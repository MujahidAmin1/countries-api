
import 'package:all_countries_api/model/country.dart';
import 'package:flutter/material.dart';

class CountryTile extends StatelessWidget {
  const CountryTile({super.key, required this.country});

  final Country country;

  String _formatPopulation(int? pop) {
    if (pop == null) return 'N/A';
    if (pop >= 1000000000) return '${(pop / 1000000000).toStringAsFixed(1)}B';
    if (pop >= 1000000) return '${(pop / 1000000).toStringAsFixed(1)}M';
    if (pop >= 1000) return '${(pop / 1000).toStringAsFixed(1)}K';
    return pop.toString();
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: Image.network(
          country.flags?.png ?? '',
          width: 48,
          height: 32,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) =>
              const Icon(Icons.flag_outlined, size: 32),
        ),
      ),
      title: Text(
        country.name ?? 'Unknown',
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(country.capital ?? 'No capital'),
          const SizedBox(height: 2),
          Text(
            '${country.region ?? ''}  •  Pop. ${_formatPopulation(country.population)}',
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
      isThreeLine: true,
      trailing: country.independent == true
          ? Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                border: Border.all(color: Colors.green.shade300),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'Independent',
                style:
                    TextStyle(fontSize: 10, color: Colors.green.shade700),
              ),
            )
          : null,
    );
  }
}