Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797597002;
	b=kjcI6zOxXnmanPvwdpBWmUqtNyTfo6XqsHekc74m9bmDaUBK4DHGrGV8ujIIhGLTm4N3
	 7LFPkkI000fzzs25a0x3HMqSL7A/OBbXmkA211mSKcYHMgyuB/7XYDbIjtBLeHaZKFDwA
	 dg250I7VDhbeH7D/L6bm95vgUwwaDYqwgioQApBYoS5t1TK6zYAhksKjeVr6iEcapb/zT
	 MbjWb8yRshqlqEo6Z+F2okFGjQ5V9+kNtkZEH6r7j5rqBXAqHhFlRv4a6i9iRN2ib9R18
	 VEUJBBscrEJE5HP1LQHFcejOHuacctN/BcsO4fC1q21fNJQJ/fSzIfEfbtLnLB3vAFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J8/6FtpeQkWRpGX8gWo2+VJicurezAGMY+As+WHQjTo=;
	b=V1VjKovSVeUmhdGq+qqw6kqlS82yo10VdlWM6vemz//FlMzvtibLcIvYVZP9/sNafESS
	 GUH0H5juRTBkAmpIYKq6PBWdRoxu68AWJE5ok98ICr6QmZoGyGWeQijFbpHOuoWqi0Ru0
	 7cWJYmkUjnkov8PBCJqzji2fNr9DwV9T9y0YEMxkHJIDpxil1z2G2BmZtt318Su9ehxJ9
	 cseca9Yyb+F1ruNDHsZGkWsHGV8qZD/XdEtly9W4jXE3qKc1STSiIlnScpZdzTUkg4sxP
	 65HmJXR99ufJtCZNh1N2TzH8fHzbFUW7sT6awNhMPkJ3t4sUpQHAlmYkVVbcTr6uXfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mGHr42MY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D17E606AAC0
	for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 12:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D17E606AAC0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mGHr42MY
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-721abbc688fso728067eaf.3
        for <syzbot@lists.linux.dev>; Fri, 18 Dec 2026 04:30:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797597000; cv=none;
        d=google.com; s=arc-20260327;
        b=HuQYRM51e4ggELhTDOoIkYYM77An1YtaJ+8Ka+sifDqBT8LXgZJNZgsmbXzguRyXYk
         YmnV6zonOQKqhaDWPo2lD1nYHTsfYlo4H5WZsTqSQ6qx7MbyuMfLL124hoCPWONLndaf
         bPkswy0ktiiwy5gexa6kpvT7mvCnUUQI5/NoJunkvQDZGiL/iUowhn+EB6pT/9oAiXjf
         /jc9av5ZKZoAjmKJkXaNshCtkJZR9yrzly5YbrayHVJRjhPdfpmvISo2ir36BHSbVzGM
         YSH3o9gzHDNCxkqbRPDGCNxhopaa68QBQUhg+4RerGOdfOgkTYg5JdKqCNC80jW4ghkb
         3m6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J8/6FtpeQkWRpGX8gWo2+VJicurezAGMY+As+WHQjTo=;
        fh=FzOGnWiZwDrhcimufOokPlKZqVxzUbRw+ywSaa9CaHI=;
        b=cQbclIzjgW2ZUB0NYgb7ld2d+ehWZbOdwgOnYKjAZ2rpxokCJYYDlzZILZd7hs0z6Q
         60h8fAAwwkP5JAl5rpwzvz03Aqh7Q8y0HkmCqkVKWaW4HAHFJ6oRn8IImTFz1WNfsm6j
         6A0ywF18tbtOAGy8u58dgOkFhaMfLtf1XtjuGu7s6R4yy+WY8cJA09a1eJkF6eAF4Io/
         Qcf/Bwd1CfY+vcnJpt644x95TcPDK7UcXUYFELAWFe4dTjzH8ZoVx0vD1HKpSOzNfxYi
         4dmFfOCBSwli0nkvW2Pfl2l/E5cJ/AT+8qV19HAz+i8cFYMqv0ORJoGGW1Xm+5I4/NIJ
         SSCA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797597000; x=1798201800; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J8/6FtpeQkWRpGX8gWo2+VJicurezAGMY+As+WHQjTo=;
        b=mGHr42MYtY3YmPpMoXprjDbk/oxg8G+yPXncjaf7LebzxEoJ34zOPWVf4DDetj3RLM
         uE+1P3ZJSNlFkm1kMyxk1aqhfo/XPdHVhHfXWa/9EE1L6xsVdb3tZUDvD731VBKCy4Tr
         p0nuzljuPZyqOT1nJlsR7UD3NZLX2pcypoBAN3IBq/PzqMXVr9LUoBuQo4I19y9T5nJ/
         ENq102b8GwfN5HAq1GENTLlxJnKE66QOLoZRfJZhcebMsqpQ5eUyOfzQh7Bl47MDVCpX
         xp3JE2nBPF0kLRH7pizc8oXjdi44xu27bdt/FCKc7m/ZAoje0cVSK/LQwOScboc5J2TL
         G4wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597000; x=1798201800;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J8/6FtpeQkWRpGX8gWo2+VJicurezAGMY+As+WHQjTo=;
        b=NNaTSfmBWAJlRyjvDXrzyraBu4ym62dE7r4awmvnCmChpsRFkLzC/yUgcVf0PAmegS
         flPxFvHbKrI+T/Ste2+q2UPScsl/O2rvEBRz2Qn5ZeJqc8Zc9EhadOHkz0UsWIYXJl3K
         NAg9KR8bV1EIrJyHAw1J2dDnQPlx0GslAIMsawKJhjUubndF0OLYnWOZj7I1YIwjCZpi
         Qb67MqMf3xTID5twYhKFbUYvOD7qmFbA467jF10VNWbtEl4VKeFPXzU+3hFdPioD19/D
         MoHgNl2YUbKj0PdJUKJKkt4wEgbFYLB1JbF7DbkSLrzlapydTXb5Jkc+Peyh+Yz10NkR
         iO4Q==
X-Forwarded-Encrypted: i=1; AL+hErFwDe4skORtnew2755SNlXK6UmDKhTJfm7LJ3F5HVlYWTiVE2ZOzaFE3+i17WxtIlPAG6gj+kA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFDijk2ecvfcHJp5RJ0QZuitg7bekOVGC/D6c6qHnfuQSvwAJfX
	7Ijm8xM0ze3OgtnYuAdmj/ODFkp0rTzMY8M63TsdT8KLK8oosBY6j4c082F6/sC6oMm+h1h71Ed
	F+fIOupg85NBAENWa/Hgef54eu85YGaLymu96gcA+
X-Gm-Gg: AZFdTZcntrbwdDbHNfz8oKs9az6JyOAr6HE82fyigzf+kkK0fD1vNYVZyxIJgtbMoIj
	XqMeDklYT/2jMBbNWgP23NgRjl/r6EknKL5+e7YSZnvpEg/bctzY2jhb0gIiZKlEf2+3PhqcOwG
	G9mp2ydQOQRo8pR2+PUu88McxkpNTodf261Tv0XRZ0r243vJrIofJKyCRKJritbdMsiq6Zpm8D0
	jO9FwMJTgSUNOIZf5z79BI3M/Ccx2KFeQrls3K8xiYuKwStbTBYScUVkL9+I7/WEQJBrtlRju05
	DOKKrbLwG23ccmGEAt364qsvFb3UIRnHwZbIkVICU7caeD9jAFGZY9/7oqXGMcfCbgNcNzHmH73
	tMs37m9mHUgROA3dDOzyCu/xrQm9qVHcVZ5+YhRGhBG76ELftpdPNbAOKrsJboVPlE95v+zTsCt
	XuaY71+zYr6MGMx3UlzhhnDauBZRuW3PKGTOxMHZiYsoSstxcJrlDffil/Eb/hpj8XQziNCh2hD
	w==
X-Received: by 2002:a05:6820:1791:b0:6ca:8e07:15 with SMTP id
 006d021491bc7-725cd5fee49mr3682034eaf.7.1797597000071; Fri, 18 Dec 2026
 04:30:00 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <c52f388b-6ed9-4a32-8fc4-6edf4573bbe3@mail.kernel.org>
In-Reply-To: <c52f388b-6ed9-4a32-8fc4-6edf4573bbe3@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Fri, 18 Dec 2026 13:29:48 +0100
X-Gm-Features: Aa3M54qLq6vuN7fK8ySfj1Uad6VvVZAfzy3a_H_21m7okyCt4QHt9H2fjYWxZlU
Message-ID: <CANp29Y6VDcV4xg2vqxx8KL7ba3xtV7voypFhabbRX5PH1KUGFQ@mail.gmail.com>
Subject: Re: [PATCH RFC] btrfs: verify device bytes_used matches dev extents
 at mount
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz reject

On Fri, Dec 18, 2026 at 10:37=E2=80=AFAM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> At mount time, btrfs reads each device's bytes_used from its device item =
in
> the chunk tree and only checks in check_dev_item() that it does not excee=
d
> total_bytes. Although btrfs_verify_dev_extents() validates that device
> extents in the device tree do not overlap and map one-to-one with chunk
> stripes, it never checks that the sum of device extent lengths equals
> bytes_used. On a corrupted image whose device item understates bytes_used
> while device extents cover all physical space, free_chunk_space and
> btrfs_update_per_profile_avail() overestimate unallocated device space.
> That allows metadata reservations to overcommit beyond the real physical
> capacity, so a subsequent tree block allocation inside a dirtied
> transaction (such as inserting the inline extent in btrfs_symlink()) fail=
s
> with -ENOSPC and triggers a transaction abort WARNING via
> btrfs_abort_should_print_stack().
>
> Track the total verified extent length per btrfs_device in a new
> verified_bytes_used field, initialized in fill_device_from_item() and
> cleared across all active and seed devices at the start of
> btrfs_verify_dev_extents(). In verify_one_dev_extent(), exit on unmapped
> extents, guard the physical_offset + physical_len boundary check with
> check_add_overflow(), and accumulate physical_len into
> dev->verified_bytes_used; also skip over non-extent keys during the devic=
e
> tree scan and release the path after the loop. Before calling
> btrfs_update_per_profile_avail(), invoke verify_devices_bytes_used() to
> compare bytes_used against verified_bytes_used for every device (includin=
g
> seed devices, while skipping BTRFS_DEV_REPLACE_DEVID) and fail the mount
> with -EUCLEAN on any mismatch.
>
> Skipping BTRFS_DEV_REPLACE_DEVID is safe because a dev-replace target
> device has no device item in the chunk tree and its bytes_used is populat=
ed
> later by btrfs_init_dev_replace() from the already-verified source device=
.
>
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemin=
i-3.8-flash syzbot
> Reported-by: syzbot+78ace53764f833cb2f8e@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D78ace53764f833cb2f8e
> Link: https://syzkaller.appspot.com/ai_job?id=3Ddb3a618f-7fcf-4654-b61d-7=
d7704e771b0
> To: "David Sterba" <dsterba@suse.com>
> To: <linux-btrfs@vger.kernel.org>
> Cc: "Chris Mason" <mason@kernel.org>
>
> ---
> diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
> index 919c74c90..2f5eb3856 100644
> --- a/fs/btrfs/volumes.c
> +++ b/fs/btrfs/volumes.c
> @@ -7833,6 +7833,7 @@ static void fill_device_from_item(struct extent_buf=
fer *leaf,
>         device->commit_total_bytes =3D device->disk_total_bytes;
>         device->bytes_used =3D btrfs_device_bytes_used(leaf, dev_item);
>         device->commit_bytes_used =3D device->bytes_used;
> +       device->verified_bytes_used =3D 0;
>         device->type =3D btrfs_device_type(leaf, dev_item);
>         device->io_align =3D btrfs_device_io_align(leaf, dev_item);
>         device->io_width =3D btrfs_device_io_width(leaf, dev_item);
> @@ -8670,6 +8671,21 @@ int btrfs_bg_type_to_factor(u64 flags)
>         return btrfs_raid_array[index].ncopies;
>  }
>
> +static void clear_devices_verified_bytes_used(struct btrfs_fs_info *fs_i=
nfo)
> +{
> +       struct btrfs_fs_devices *seed_devs;
> +       struct btrfs_device *dev;
> +
> +       mutex_lock(&uuid_mutex);
> +       list_for_each_entry(dev, &fs_info->fs_devices->devices, dev_list)
> +               dev->verified_bytes_used =3D 0;
> +       list_for_each_entry(seed_devs, &fs_info->fs_devices->seed_list, s=
eed_list) {
> +               list_for_each_entry(dev, &seed_devs->devices, dev_list)
> +                       dev->verified_bytes_used =3D 0;
> +       }
> +       mutex_unlock(&uuid_mutex);
> +}
> +
>  static int verify_one_dev_extent(struct btrfs_fs_info *fs_info,
>                                  u64 chunk_offset, u64 devid,
>                                  u64 physical_offset, u64 physical_len)
> @@ -8677,6 +8693,7 @@ static int verify_one_dev_extent(struct btrfs_fs_in=
fo *fs_info,
>         struct btrfs_dev_lookup_args args =3D { .devid =3D devid };
>         struct btrfs_chunk_map *map;
>         struct btrfs_device *dev;
> +       u64 physical_end;
>         u64 stripe_len;
>         bool found =3D false;
>         int ret =3D 0;
> @@ -8731,6 +8748,7 @@ static int verify_one_dev_extent(struct btrfs_fs_in=
fo *fs_info,
>         "dev extent physical offset %llu devid %llu has no corresponding =
chunk",
>                         physical_offset, devid);
>                 ret =3D -EUCLEAN;
> +               goto out;
>         }
>
>         /* Make sure no dev extent is beyond device boundary */
> @@ -8741,7 +8759,8 @@ static int verify_one_dev_extent(struct btrfs_fs_in=
fo *fs_info,
>                 goto out;
>         }
>
> -       if (unlikely(physical_offset + physical_len > dev->disk_total_byt=
es)) {
> +       if (unlikely(check_add_overflow(physical_offset, physical_len, &p=
hysical_end) ||
> +                    physical_end > dev->disk_total_bytes)) {
>                 btrfs_err(fs_info,
>  "dev extent devid %llu physical offset %llu len %llu is beyond device bo=
undary %llu",
>                           devid, physical_offset, physical_len,
> @@ -8763,6 +8782,8 @@ static int verify_one_dev_extent(struct btrfs_fs_in=
fo *fs_info,
>                 }
>         }
>
> +       dev->verified_bytes_used +=3D physical_len;
> +
>  out:
>         btrfs_free_chunk_map(map);
>         return ret;
> @@ -8791,6 +8812,42 @@ static int verify_chunk_dev_extent_mapping(struct =
btrfs_fs_info *fs_info)
>         return ret;
>  }
>
> +static int verify_devices_bytes_used(const struct btrfs_fs_info *fs_info=
)
> +{
> +       struct btrfs_fs_devices *seed_devs;
> +       struct btrfs_device *dev;
> +       int ret =3D 0;
> +
> +       mutex_lock(&uuid_mutex);
> +       list_for_each_entry(dev, &fs_info->fs_devices->devices, dev_list)=
 {
> +               if (dev->devid =3D=3D BTRFS_DEV_REPLACE_DEVID)
> +                       continue;
> +               if (unlikely(dev->bytes_used !=3D dev->verified_bytes_use=
d)) {
> +                       btrfs_err(fs_info,
> +                       "devid %llu bytes used mismatch, have %llu expect=
 %llu",
> +                                 dev->devid, dev->bytes_used,
> +                                 dev->verified_bytes_used);
> +                       ret =3D -EUCLEAN;
> +                       goto out;
> +               }
> +       }
> +       list_for_each_entry(seed_devs, &fs_info->fs_devices->seed_list, s=
eed_list) {
> +               list_for_each_entry(dev, &seed_devs->devices, dev_list) {
> +                       if (unlikely(dev->bytes_used !=3D dev->verified_b=
ytes_used)) {
> +                               btrfs_err(fs_info,
> +                       "devid %llu bytes used mismatch, have %llu expect=
 %llu",
> +                                         dev->devid, dev->bytes_used,
> +                                         dev->verified_bytes_used);
> +                               ret =3D -EUCLEAN;
> +                               goto out;
> +                       }
> +               }
> +       }
> +out:
> +       mutex_unlock(&uuid_mutex);
> +       return ret;
> +}
> +
>  /*
>   * Ensure that all dev extents are mapped to correct chunk, otherwise
>   * later chunk allocation/free would cause unexpected behavior.
> @@ -8820,6 +8877,8 @@ int btrfs_verify_dev_extents(struct btrfs_fs_info *=
fs_info)
>         if (btrfs_test_opt(fs_info, IGNOREBADROOTS))
>                 return 0;
>
> +       clear_devices_verified_bytes_used(fs_info);
> +
>         key.objectid =3D 1;
>         key.type =3D BTRFS_DEV_EXTENT_KEY;
>         key.offset =3D 0;
> @@ -8852,7 +8911,7 @@ int btrfs_verify_dev_extents(struct btrfs_fs_info *=
fs_info)
>
>                 btrfs_item_key_to_cpu(leaf, &key, slot);
>                 if (key.type !=3D BTRFS_DEV_EXTENT_KEY)
> -                       break;
> +                       goto next;
>                 devid =3D key.objectid;
>                 physical_offset =3D key.offset;
>
> @@ -8875,6 +8934,7 @@ int btrfs_verify_dev_extents(struct btrfs_fs_info *=
fs_info)
>                 prev_devid =3D devid;
>                 prev_dev_ext_end =3D physical_offset + physical_len;
>
> +next:
>                 ret =3D btrfs_next_item(root, path);
>                 if (ret < 0)
>                         return ret;
> @@ -8883,12 +8943,17 @@ int btrfs_verify_dev_extents(struct btrfs_fs_info=
 *fs_info)
>                         break;
>                 }
>         }
> +       btrfs_release_path(path);
>
>         /* Ensure all chunks have corresponding dev extents */
>         ret =3D verify_chunk_dev_extent_mapping(fs_info);
>         if (ret < 0)
>                 return ret;
>
> +       ret =3D verify_devices_bytes_used(fs_info);
> +       if (ret < 0)
> +               return ret;
> +
>         mutex_lock(&fs_info->chunk_mutex);
>         btrfs_update_per_profile_avail(fs_info);
>         mutex_unlock(&fs_info->chunk_mutex);
> diff --git a/fs/btrfs/volumes.h b/fs/btrfs/volumes.h
> index 1c4cfb21a..49368b0f2 100644
> --- a/fs/btrfs/volumes.h
> +++ b/fs/btrfs/volumes.h
> @@ -217,6 +217,9 @@ struct btrfs_device {
>          * available space calculation.
>          */
>         u64 per_profile_allocated;
> +
> +       /* For mount time dev extent verification. */
> +       u64 verified_bytes_used;
>  };
>
>  /*
>
>
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> --
> This is an AI-generated patch subject to moderation.
> Reply with '#syz upstream' to Sign-off the patch as a human author
> and send it to the upstream kernel mailing lists.
> Reply with '#syz reject' to reject it ('#syz unreject' to undo).
> Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' t=
o undo).
>
> See https://goo.gle/syzbot-ai-patches for information about AI-generated =
patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
>
> --
> You received this message because you are subscribed to the Google Groups=
 "syzkaller-upstream-moderation" group.
> To unsubscribe from this group and stop receiving emails from it, send an=
 email to syzkaller-upstream-moderation+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller=
-upstream-moderation/c52f388b-6ed9-4a32-8fc4-6edf4573bbe3%40mail.kernel.org=
.
